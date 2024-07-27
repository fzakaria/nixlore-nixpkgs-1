From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] python311Packages.python-openstackclient: use sphinxHook
Date: Sat, 27 Jul 2024 19:18:23 +0000
Message-ID: <330486.patch.65d7a89e6027@nixpkgs.nixlore.dev>
In-Reply-To: <330486@nixpkgs.nixlore.dev>
References: <330486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330486/commits/65d7a89e6027664a039327e9be49b306f216b5ce
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-openstackclient/default.nix              | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
index fc48197864ab..e77afb78c81b 100644
--- a/pkgs/development/python-modules/python-openstackclient/default.nix
+++ b/pkgs/development/python-modules/python-openstackclient/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   ddt,
-  installShellFiles,
   openstackdocstheme,
   osc-lib,
   pbr,
@@ -11,7 +10,7 @@
   python-keystoneclient,
   python-novaclient,
   requests-mock,
-  sphinx,
+  sphinxHook,
   sphinxcontrib-apidoc,
   stestr,
 }:
@@ -27,12 +26,13 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    installShellFiles
     openstackdocstheme
-    sphinx
+    sphinxHook
     sphinxcontrib-apidoc
   ];
 
+  sphinxBuilders = [ "man" ];
+
   propagatedBuildInputs = [
     osc-lib
     pbr
@@ -41,11 +41,6 @@ buildPythonPackage rec {
     python-novaclient
   ];
 
-  postInstall = ''
-    sphinx-build -a -E -d doc/build/doctrees -b man doc/source doc/build/man
-    installManPage doc/build/man/openstack.1
-  '';
-
   nativeCheckInputs = [
     ddt
     stestr
