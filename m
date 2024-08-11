From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.commitizen: format with nixfmt
Date: Sun, 11 Aug 2024 18:59:19 +0000
Message-ID: <333970.patch.75bde306d714@nixpkgs.nixlore.dev>
In-Reply-To: <333970@nixpkgs.nixlore.dev>
References: <333970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333970/commits/75bde306d714a93415b626d6d18c26494200e296
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/commitizen/default.nix     | 75 ++++++++++---------
 1 file changed, 39 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/python-modules/commitizen/default.nix b/pkgs/development/python-modules/commitizen/default.nix
index e48a95b98bcf..636d6c7334b6 100644
--- a/pkgs/development/python-modules/commitizen/default.nix
+++ b/pkgs/development/python-modules/commitizen/default.nix
@@ -1,31 +1,32 @@
-{ lib
-, commitizen
-, fetchFromGitHub
-, buildPythonPackage
-, git
-, pythonOlder
-, stdenv
-, installShellFiles
-, poetry-core
-, nix-update-script
-, testers
-, argcomplete
-, charset-normalizer
-, colorama
-, decli
-, importlib-metadata
-, jinja2
-, packaging
-, pyyaml
-, questionary
-, termcolor
-, tomlkit
-, py
-, pytest-freezer
-, pytest-mock
-, pytest-regressions
-, pytest7CheckHook
-, deprecated
+{
+  lib,
+  commitizen,
+  fetchFromGitHub,
+  buildPythonPackage,
+  git,
+  pythonOlder,
+  stdenv,
+  installShellFiles,
+  poetry-core,
+  nix-update-script,
+  testers,
+  argcomplete,
+  charset-normalizer,
+  colorama,
+  decli,
+  importlib-metadata,
+  jinja2,
+  packaging,
+  pyyaml,
+  questionary,
+  termcolor,
+  tomlkit,
+  py,
+  pytest-freezer,
+  pytest-mock,
+  pytest-regressions,
+  pytest7CheckHook,
+  deprecated,
 }:
 
 buildPythonPackage rec {
@@ -108,13 +109,12 @@ buildPythonPackage rec {
     let
       register-python-argcomplete = lib.getExe' argcomplete "register-python-argcomplete";
     in
-    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
-      ''
-        installShellCompletion --cmd cz \
-          --bash <(${register-python-argcomplete} --shell bash $out/bin/cz) \
-          --zsh <(${register-python-argcomplete} --shell zsh $out/bin/cz) \
-          --fish <(${register-python-argcomplete} --shell fish $out/bin/cz)
-      '';
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd cz \
+        --bash <(${register-python-argcomplete} --shell bash $out/bin/cz) \
+        --zsh <(${register-python-argcomplete} --shell zsh $out/bin/cz) \
+        --fish <(${register-python-argcomplete} --shell fish $out/bin/cz)
+    '';
 
   passthru = {
     updateScript = nix-update-script { };
@@ -130,6 +130,9 @@ buildPythonPackage rec {
     changelog = "https://github.com/commitizen-tools/commitizen/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     mainProgram = "cz";
-    maintainers = with maintainers; [ lovesegfault anthonyroussel ];
+    maintainers = with maintainers; [
+      lovesegfault
+      anthonyroussel
+    ];
   };
 }
