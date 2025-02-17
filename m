From: "Treelar" <me@treelar.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.configshell: change format to pyproject
Date: Mon, 17 Feb 2025 20:59:46 +0000
Message-ID: <382932.patch.bd383c46aadf@nixpkgs.nixlore.dev>
In-Reply-To: <382932@nixpkgs.nixlore.dev>
References: <382932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382932/commits/bd383c46aadf72207262940f7d395bf6d90d265b
X-GitHub-Login: ninjawarrior1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update default.nix

Update default.nix

whoops

suggested changes
---
 pkgs/development/python-modules/configshell/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/configshell/default.nix b/pkgs/development/python-modules/configshell/default.nix
index ff65269cb932..796e9918a708 100644
--- a/pkgs/development/python-modules/configshell/default.nix
+++ b/pkgs/development/python-modules/configshell/default.nix
@@ -5,12 +5,14 @@
   pyparsing,
   six,
   urwid,
+  hatchling,
+  hatch-vcs,
 }:
 
 buildPythonPackage rec {
   pname = "configshell";
   version = "2.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "open-iscsi";
@@ -19,6 +21,11 @@ buildPythonPackage rec {
     hash = "sha256-lP3WT9ASEj6WiCrurSU/e9FhIaeoQW/n9hi1XZMnV4Q=";
   };
 
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
   propagatedBuildInputs = [
     pyparsing
     six
