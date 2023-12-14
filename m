From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: do not forcibly disable rustc parallelism
Date: Thu, 14 Dec 2023 03:39:31 +0000
Message-ID: <274135.patch.b143358b2755@nixpkgs.nixlore.dev>
In-Reply-To: <274135@nixpkgs.nixlore.dev>
References: <274135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274135/commits/b143358b2755deb575d2bd4c1ab90bca134c155d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildRustCrate currently sets `codegen-units` to `1` if unspecified.
This option controls the amount of process-level parallelism that
LLVM employs during the build.

The [default is supposed to be
16](https://doc.rust-lang.org/rustc/codegen-options/index.html#codegen-units).
By forcing this to `1` we are disabling all intra-derivation
parallelism.  This makes `buildRustCrate` and `crate2nix` much
slower than `cargo`; we shouldn't do that!
---
 pkgs/build-support/rust/build-rust-crate/build-crate.nix     | 2 ++
 pkgs/build-support/rust/build-rust-crate/configure-crate.nix | 4 +++-
 pkgs/build-support/rust/build-rust-crate/default.nix         | 2 +-
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
index e842b6a3f501..a4823112c07a 100644
--- a/pkgs/build-support/rust/build-rust-crate/build-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
@@ -15,7 +15,9 @@
     baseRustcOpts =
       [
         (if release then "-C opt-level=3" else "-C debuginfo=2")
+      ] ++ lib.optional (codegenUnits!=null) [
         "-C codegen-units=${toString codegenUnits}"
+      ] ++ [
         "--remap-path-prefix=$NIX_BUILD_TOP=/"
         (mkRustcDepArgs dependencies crateRenames)
         (mkRustcFeatureArgs crateFeatures)
diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
index d837d0012590..1836801d8ba8 100644
--- a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
@@ -26,7 +26,9 @@ let version_ = lib.splitString "-" crateVersion;
     version = lib.splitVersion (lib.head version_);
     rustcOpts = lib.foldl' (opts: opt: opts + " " + opt)
         (if release then "-C opt-level=3" else "-C debuginfo=2")
-        (["-C codegen-units=${toString codegenUnits}"] ++ extraRustcOptsForBuildRs);
+        (lib.optionals (codegenUnits!=null) [
+          "-C codegen-units=${toString codegenUnits}"
+        ] ++ extraRustcOptsForBuildRs);
     buildDeps = mkRustcDepArgs buildDependencies crateRenames;
     authors = lib.concatStringsSep ":" crateAuthors;
     optLevel = if release then 3 else 0;
diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index 1760ab6e99a6..04a2cbe6b7ba 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -326,7 +326,7 @@ crate_: lib.makeOverridable
       colors = lib.attrByPath [ "colors" ] "always" crate;
       extraLinkFlags = lib.concatStringsSep " " (crate.extraLinkFlags or [ ]);
       edition = crate.edition or null;
-      codegenUnits = if crate ? codegenUnits then crate.codegenUnits else 1;
+      codegenUnits = crate.codegenUnits or null;
       extraRustcOpts =
         lib.optionals (crate ? extraRustcOpts) crate.extraRustcOpts
           ++ extraRustcOpts_
