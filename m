From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] charmcraft: 3.4.5 -> 3.5.0
Date: Thu, 01 May 2025 09:54:13 +0000
Message-ID: <403264.patch.8a5386533f1b@nixpkgs.nixlore.dev>
In-Reply-To: <403264@nixpkgs.nixlore.dev>
References: <403264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403264/commits/8a5386533f1bf16efa01ce84564be8ef03f511ee
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/charmcraft/package.nix | 59 ++++++++------------------
 1 file changed, 17 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/ch/charmcraft/package.nix b/pkgs/by-name/ch/charmcraft/package.nix
index da442fc12d58..8d39d10f6837 100644
--- a/pkgs/by-name/ch/charmcraft/package.nix
+++ b/pkgs/by-name/ch/charmcraft/package.nix
@@ -1,19 +1,20 @@
 {
   lib,
-  git,
+  gitMinimal,
   python3,
   fetchFromGitHub,
   nix-update-script,
-  testers,
-  charmcraft,
   cacert,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 let
+  version = "4.10.0";
   python = python3.override {
     self = python;
     packageOverrides = self: super: {
-      craft-application = super.craft-application.overridePythonAttrs (old: rec {
-        version = "4.10.0";
+      craft-application = super.craft-application.overridePythonAttrs (old: {
+        inherit version;
         src = fetchFromGitHub {
           owner = "canonical";
           repo = "craft-application";
@@ -21,28 +22,9 @@ let
           hash = "sha256-9M49/XQuWwKuQqseleTeZYcrwd/S16lNCljvlVsoXbs=";
         };
 
-        patches = [ ];
-
         postPatch = ''
-          substituteInPlace pyproject.toml \
-            --replace-fail "setuptools==75.8.0" "setuptools"
-
-          substituteInPlace craft_application/git/_git_repo.py \
-            --replace-fail "/snap/core22/current/etc/ssl/certs" "${cacert}/etc/ssl/certs"
-        '';
-
-        preCheck = ''
-          export HOME=$(mktemp -d)
-
-          # Tests require access to /etc/os-release, which isn't accessible in
-          # the test environment, so create a fake file, and modify the code
-          # to look for it.
-          echo 'ID=nixos' > $HOME/os-release
-          echo 'NAME=NixOS' >> $HOME/os-release
-          echo 'VERSION_ID="24.05"' >> $HOME/os-release
-
-          substituteInPlace craft_application/util/platforms.py \
-            --replace-fail "os_utils.OsRelease()" "os_utils.OsRelease(os_release_file='$HOME/os-release')"
+          substituteInPlace pyproject.toml --replace-fail "setuptools==75.8.0" "setuptools"
+          substituteInPlace craft_application/git/_git_repo.py --replace-fail "/snap/core22/current/etc/ssl/certs" "${cacert}/etc/ssl/certs"
         '';
       });
     };
@@ -50,7 +32,7 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "charmcraft";
-  version = "3.4.6";
+  version = "3.5.0";
 
   pyproject = true;
 
@@ -58,7 +40,7 @@ python.pkgs.buildPythonApplication rec {
     owner = "canonical";
     repo = "charmcraft";
     tag = version;
-    hash = "sha256-i7XhsVmeO3fzAWCQ1v9J/dv4oSdN00svauIColQcj9A=";
+    hash = "sha256-NIOfjd4r9mDP0x1IpIVJlU+Aza0a17bc3jDxtInrf4A=";
   };
 
   postPatch = ''
@@ -113,14 +95,11 @@ python.pkgs.buildPythonApplication rec {
     ]
     ++ [
       cacert
-      git
+      gitMinimal
+      versionCheckHook
+      writableTmpDirAsHomeHook
     ];
 
-  preCheck = ''
-    mkdir -p check-phase
-    export HOME="$(pwd)/check-phase"
-  '';
-
   pytestFlagsArray = [ "tests/unit" ];
 
   disabledTests = [
@@ -130,14 +109,10 @@ python.pkgs.buildPythonApplication rec {
     "test_read_charm_from_yaml_file_self_contained_success[full-platforms.yaml]"
   ];
 
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = charmcraft;
-      command = "env SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt HOME=$(mktemp -d) charmcraft --version";
-      version = "charmcraft ${version}";
-    };
-  };
+  versionCheckProgramArg = "--version";
+  versionCheckKeepEnvironment = [ "SSL_CERT_FILE" ];
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     mainProgram = "charmcraft";
