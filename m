From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] python311Packages.cliff: use sphinxHook
Date: Sat, 27 Jul 2024 19:18:21 +0000
Message-ID: <330486.patch.e0f2264c1421@nixpkgs.nixlore.dev>
In-Reply-To: <330486@nixpkgs.nixlore.dev>
References: <330486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330486/commits/e0f2264c14212a6682ce41eeae6e77c750fd97c7
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cliff/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/cliff/default.nix b/pkgs/development/python-modules/cliff/default.nix
index 88c01daa680c..416a34be304d 100644
--- a/pkgs/development/python-modules/cliff/default.nix
+++ b/pkgs/development/python-modules/cliff/default.nix
@@ -5,7 +5,6 @@
   autopage,
   cmd2,
   importlib-metadata,
-  installShellFiles,
   openstackdocstheme,
   pbr,
   prettytable,
@@ -13,7 +12,7 @@
   pyyaml,
   setuptools,
   stevedore,
-  sphinx,
+  sphinxHook,
   callPackage,
 }:
 
@@ -34,12 +33,13 @@ buildPythonPackage rec {
   '';
 
   build-system = [
-    installShellFiles
     openstackdocstheme
     setuptools
-    sphinx
+    sphinxHook
   ];
 
+  sphinxBuilders = [ "man" ];
+
   dependencies = [
     autopage
     cmd2
@@ -51,11 +51,6 @@ buildPythonPackage rec {
     stevedore
   ];
 
-  postInstall = ''
-    sphinx-build -a -E -d doc/build/doctrees -b man doc/source doc/build/man
-    installManPage doc/build/man/cliff.1
-  '';
-
   # check in passthru.tests.pytest to escape infinite recursion with stestr
   doCheck = false;
 
