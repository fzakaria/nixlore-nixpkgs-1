From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/34] python312Packages.commitizen: use `gitSetupHook`
Date: Tue, 13 May 2025 06:13:41 +0000
Message-ID: <406679.patch.3362f1a97e6e@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/3362f1a97e6e799582f670c242371fccea6d4618
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/commitizen/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/commitizen/default.nix b/pkgs/development/python-modules/commitizen/default.nix
index 57831c87e135..0ca92814d195 100644
--- a/pkgs/development/python-modules/commitizen/default.nix
+++ b/pkgs/development/python-modules/commitizen/default.nix
@@ -3,7 +3,6 @@
   commitizen,
   fetchFromGitHub,
   buildPythonPackage,
-  gitMinimal,
   pythonOlder,
   stdenv,
   installShellFiles,
@@ -21,6 +20,8 @@
   questionary,
   termcolor,
   tomlkit,
+  gitMinimal,
+  gitSetupHook,
   py,
   pytest-freezer,
   pytest-mock,
@@ -71,6 +72,7 @@ buildPythonPackage rec {
     argcomplete
     deprecated
     gitMinimal
+    gitSetupHook
     py
     pytest-freezer
     pytest-mock
@@ -84,9 +86,6 @@ buildPythonPackage rec {
   # which requires a valid HOME directory.
   preCheck = ''
     export HOME="$(mktemp -d)"
-
-    git config --global user.name "Nix Builder"
-    git config --global user.email "nix-builder@nixos.org"
     git init .
   '';
 
