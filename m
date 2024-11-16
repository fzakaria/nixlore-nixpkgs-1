From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos-rebuild-ng: reduce build closure by moving checks to passthru.tests
Date: Sat, 16 Nov 2024 13:48:02 +0000
Message-ID: <356468.patch.d55f8c84a5af@nixpkgs.nixlore.dev>
In-Reply-To: <356468@nixpkgs.nixlore.dev>
References: <356468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356468/commits/d55f8c84a5af62834e028bc59c10f7daeb67d1de
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/README.md   |  8 +++-
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix | 46 +++++++++++++++-----
 2 files changed, 41 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/README.md b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
index cc2419844ef8..2be78b6f3b4c 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/README.md
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
@@ -96,4 +96,10 @@ And use `nixos-rebuild-ng` instead of `nixos-rebuild`.
 - [ ] Improve documentation
 - [ ] `nixos-rebuild repl` (calling old `nixos-rebuild` for now)
 - [ ] `nix` build/bootstrap
-- [ ] Reduce build closure
+- [ ] Generate tab completion via [`shtab`](https://docs.iterative.ai/shtab/)
+- [x] Reduce build closure
+
+## TODON'T
+
+- Reimplement `systemd-run` logic (will be moved to the new
+  [`apply`](https://github.com/NixOS/nixpkgs/pull/344407) script)
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index b97387c9cc5f..ecb6fa7d1fd3 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -3,10 +3,12 @@
   installShellFiles,
   nix,
   nixos-rebuild,
+  nixos-rebuild-ng,
   python3,
+  runCommand,
   withNgSuffix ? true,
 }:
-python3.pkgs.buildPythonApplication {
+python3.pkgs.buildPythonApplication rec {
   pname = "nixos-rebuild-ng";
   version = "0.0.0";
   src = ./src;
@@ -18,7 +20,6 @@ python3.pkgs.buildPythonApplication {
 
   dependencies = with python3.pkgs; [
     tabulate
-    types-tabulate
   ];
 
   nativeBuildInputs = [
@@ -55,20 +56,41 @@ python3.pkgs.buildPythonApplication {
 
   nativeCheckInputs = with python3.pkgs; [
     pytestCheckHook
-    mypy
-    ruff
   ];
 
   pytestFlagsArray = [ "-vv" ];
 
-  postCheck = ''
-    echo -e "\x1b[32m## run mypy\x1b[0m"
-    mypy nixos_rebuild tests
-    echo -e "\x1b[32m## run ruff\x1b[0m"
-    ruff check nixos_rebuild tests
-    echo -e "\x1b[32m## run ruff format\x1b[0m"
-    ruff format --check nixos_rebuild tests
-  '';
+  # NOTE: this is a CI test rather than a build-time test because we want to
+  # keep the build closures small
+  passthru.tests = {
+    ci =
+      runCommand "${pname}-ci"
+        {
+          nativeBuildInputs = [
+            nixos-rebuild-ng # to trigger build
+            (python3.withPackages (
+              ps: with ps; [
+                mypy
+                pytest
+                ruff
+                types-tabulate
+              ]
+            ))
+          ];
+        }
+        ''
+          export RUFF_CACHE_DIR="$(mktemp -d)"
+
+          echo -e "\x1b[32m## run mypy\x1b[0m"
+          mypy ${src}
+          echo -e "\x1b[32m## run ruff\x1b[0m"
+          ruff check ${src}
+          echo -e "\x1b[32m## run ruff format\x1b[0m"
+          ruff format --check ${src}
+
+          touch $out
+        '';
+  };
 
   meta = {
     description = "Rebuild your NixOS configuration and switch to it, on local hosts and remote";
