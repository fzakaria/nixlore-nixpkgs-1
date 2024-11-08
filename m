From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python313Packages.coloredlogs: use pep517 builder
Date: Fri, 08 Nov 2024 22:49:41 +0000
Message-ID: <354627.patch.562de2dd84cf@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/562de2dd84cf174721ff2cfb5129a5a84eb8cbae
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coloredlogs/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coloredlogs/default.nix b/pkgs/development/python-modules/coloredlogs/default.nix
index 09dbc726cfc1..c3852dc4ad07 100644
--- a/pkgs/development/python-modules/coloredlogs/default.nix
+++ b/pkgs/development/python-modules/coloredlogs/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch2,
+  setuptools,
   humanfriendly,
   verboselogs,
   capturer,
@@ -15,7 +16,7 @@
 buildPythonPackage rec {
   pname = "coloredlogs";
   version = "15.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xolox";
@@ -33,7 +34,9 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = [ humanfriendly ];
+  build-system = [ setuptools ];
+
+  dependencies = [ humanfriendly ];
 
   nativeCheckInputs = [
     pytestCheckHook
