From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.pygame-gui: harden, migrate to pyproject=true
Date: Wed, 01 May 2024 22:08:13 +0000
Message-ID: <308381.patch.6bbf0a7e1f48@nixpkgs.nixlore.dev>
In-Reply-To: <308381@nixpkgs.nixlore.dev>
References: <308381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308381/commits/6bbf0a7e1f48c483d4ffbaaf72ce94765281e5e7
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygame-gui/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygame-gui/default.nix b/pkgs/development/python-modules/pygame-gui/default.nix
index fd82fed8995e..e74448a30768 100644
--- a/pkgs/development/python-modules/pygame-gui/default.nix
+++ b/pkgs/development/python-modules/pygame-gui/default.nix
@@ -2,6 +2,7 @@
 , pkgs
 , buildPythonPackage
 , fetchFromGitHub
+, setuptools
 , pygame-ce
 , python-i18n
 , pytestCheckHook
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "pygame-gui";
   version = "0610";
-  format = "setuptools";
+  pyproject = true;
   # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
@@ -20,6 +21,10 @@ buildPythonPackage rec {
     hash = "sha256-PVNi/I174AyEEjc+N2UGtgOYSGAgVQbqrKkWZnjOxFY=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     pygame-ce
     python-i18n
@@ -27,7 +32,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pygame_gui/core/utility.py \
-      --replace "xsel" "${pkgs.xsel}/bin/xsel"
+      --replace-fail "xsel" "${lib.getExe pkgs.xsel}"
   '';
 
   nativeCheckInputs = [ pytestCheckHook ];
