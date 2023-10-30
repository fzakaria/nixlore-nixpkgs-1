From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-llvm-cov: 0.5.33 -> 0.5.35
Date: Mon, 30 Oct 2023 23:34:29 +0000
Message-ID: <261650.c1786206678@nixpkgs.nixlore.dev>
In-Reply-To: <261650@nixpkgs.nixlore.dev>
References: <261650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261650#issuecomment-1786206678
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The secret sauce was
```
preCheck = ''
  git restore --staged .
'';
```
because for some reason doing `fetchFromGitHub { leaveDotGit = true; ... }` leaves every file staged as deleted but then also still in the working tree as untracked. You can see this for yourself by doing e.g.
```
preCheck = ''
  git status
  exit 1
'';
```
and then looking at the logs. Pretty surprising behavior, if you ask me. Anyway, this matters for `cargo-llvm-cov` because its test suite relies on `git ls-files` to figure out which files to copy to generate the test projects.

Click to expand fully working patch
```diff
diff --git a/pkgs/development/tools/rust/cargo-llvm-cov/default.nix b/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
index b384187c8d14..d9a1d5c10d07 100644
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
@@ -69,6 +71,14 @@ rustPlatform.buildRustPackage {
   LLVM_COV = "${llvm}/bin/llvm-cov";
   LLVM_PROFDATA = "${llvm}/bin/llvm-profdata";
 
+  nativeCheckInputs = [
+    git
+  ];
+
+  preCheck = ''
+    git restore --staged .
+  '';
+
   meta = {
     inherit homepage;
     changelog = homepage + "/blob/v${version}/CHANGELOG.md";
```
Also, <https://github.com/taiki-e/cargo-llvm-cov/releases/tag/v0.5.36> exists now.
