From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/48] rust-bindgen: fix with __structuredAttrs
Date: Fri, 27 Oct 2023 11:34:39 +0000
Message-ID: <263773.patch.eb6b8b6d97bc@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/eb6b8b6d97bcb76b69b9e6c5c5e1d66127921fff
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/bindgen/default.nix   | 8 +++++---
 pkgs/development/tools/rust/bindgen/unwrapped.nix | 2 +-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/rust/bindgen/default.nix b/pkgs/development/tools/rust/bindgen/default.nix
index 462eb6022c5a..d3bb0e2b6132 100644
--- a/pkgs/development/tools/rust/bindgen/default.nix
+++ b/pkgs/development/tools/rust/bindgen/default.nix
@@ -4,9 +4,11 @@ let
   self = runCommand "rust-bindgen-${rust-bindgen-unwrapped.version}"
     {
       #for substituteAll
-      inherit bash;
-      unwrapped = rust-bindgen-unwrapped;
-      libclang = clang.cc.lib;
+      env = {
+        inherit bash;
+        unwrapped = rust-bindgen-unwrapped;
+        libclang = clang.cc.lib;
+      };
       meta = rust-bindgen-unwrapped.meta // {
         longDescription = rust-bindgen-unwrapped.meta.longDescription + ''
           This version of bindgen is wrapped with the required compiler flags
diff --git a/pkgs/development/tools/rust/bindgen/unwrapped.nix b/pkgs/development/tools/rust/bindgen/unwrapped.nix
index a6aeb9854697..36b9d087d26e 100644
--- a/pkgs/development/tools/rust/bindgen/unwrapped.nix
+++ b/pkgs/development/tools/rust/bindgen/unwrapped.nix
@@ -26,7 +26,7 @@ in rustPlatform.buildRustPackage rec {
   doCheck = true;
   nativeCheckInputs = [ clang ];
 
-  RUSTFMT = "${rustfmt-nightly}/bin/rustfmt";
+  env.RUSTFMT = "${rustfmt-nightly}/bin/rustfmt";
 
   preCheck = ''
     # for the ci folder, notably
