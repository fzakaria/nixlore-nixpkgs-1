From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-llvm-cov: 0.5.33 -> 0.5.35
Date: Mon, 30 Oct 2023 21:18:15 +0000
Message-ID: <261650.c1786061535@nixpkgs.nixlore.dev>
In-Reply-To: <261650@nixpkgs.nixlore.dev>
References: <261650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261650#issuecomment-1786061535
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This part of the release broke the tests for us: https://github.com/taiki-e/cargo-llvm-cov/compare/v0.5.33...v0.5.34#diff-1e945b89ea291b412e6b40b574d24c7335a61b6b3745d734e946975134c44cadR131

This helps but doesn't fix it:

```diff
diff --git a/pkgs/development/tools/rust/cargo-llvm-cov/default.nix b/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
index b384187c8d14..33251230b199 100644
--- a/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
+++ b/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
@@ -21,6 +21,7 @@
 , fetchFromGitHub
 , rustPlatform
 , rustc
+, git
 }:
 
 let
@@ -54,7 +55,8 @@ rustPlatform.buildRustPackage {
     inherit owner;
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-ux4vVpejMkHwXxYS+LGoJufb4CiBHU7jjLX8glubnVU=";
+    sha256 = "sha256-059k2z+ZtpWgZjoFZKIHF+OHYnBcUUO/4REWW5XRHkw=";
+    leaveDotGit = true;
   };
 
   # Upstream doesn't include the lockfile so we need to add it back
@@ -69,6 +71,10 @@ rustPlatform.buildRustPackage {
   LLVM_COV = "${llvm}/bin/llvm-cov";
   LLVM_PROFDATA = "${llvm}/bin/llvm-profdata";
 
+  nativeCheckInputs = [
+    git
+  ];
+
   meta = {
     inherit homepage;
     changelog = homepage + "/blob/v${version}/CHANGELOG.md";
```

After applying that patch, I'm now I'm seeing errors like:

```
---- virtual1 stdout ----
thread 'virtual1' panicked at 'assertion failed: `self.status.success()`:

STDOUT:
------------------------------------------------------------

------------------------------------------------------------

STDERR:
------------------------------------------------------------
error: process didn't exit successfully: `/nix/store/9vxskkmmmqh2r72x63g2rr7vf93da577-cargo-1.72.0/bin/.cargo-wrapped locate-project --message-format plain` (exit status: 101)
--- stderr
error: could not find `Cargo.toml` in `/build/.tmp47f2rX` or any parent directory


------------------------------------------------------------
', tests/test.rs:37:9
```

Doing some `nix develop .#cargo-llvm-cov` and `cargoCheckHook` and `println!()` debugging suggests these errors are because nothing is getting copied into the temporary directories. Running `git ls-files` by hand inside `source` writes nothing to stdout. Don't know why (yet?).
