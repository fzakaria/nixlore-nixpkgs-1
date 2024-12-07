From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python312Packages.withings-sync: 4.2.6 -> 4.2.7
Date: Sat, 07 Dec 2024 23:48:08 +0000
Message-ID: <362977.patch.be3f1e4d1f9d@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977/commits/be3f1e4d1f9dab524621d21d8d425c6f82f288fb
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaroslawhartman/withings-sync/compare/refs/tags/v4.2.6...v4.2.7

Changelog: https://github.com/jaroslawhartman/withings-sync/releases/tag/v4.2.7
---
 pkgs/development/python-modules/withings-sync/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/withings-sync/default.nix b/pkgs/development/python-modules/withings-sync/default.nix
index 928403789a33..66278db6c2e4 100644
--- a/pkgs/development/python-modules/withings-sync/default.nix
+++ b/pkgs/development/python-modules/withings-sync/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "withings-sync";
-  version = "4.2.6";
+  version = "4.2.7";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -21,14 +21,16 @@ buildPythonPackage rec {
     owner = "jaroslawhartman";
     repo = "withings-sync";
     rev = "refs/tags/v${version}";
-    hash = "sha256-rljzE/sEVBqG2vWcKmoC2fm9I06onMmDkf60rkq9k3g=";
+    hash = "sha256-ySl2nRR8t7c3NhjgjSzLQ+hcJuh+kx5aoaVPJF56HR0=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-fail 'read(".VERSION")' '"${version}"'
+      --replace-fail "1.0.0.dev1" "${version}"
   '';
 
+  pythonRelaxDeps = true;
+
   build-system = [ setuptools ];
 
   dependencies = [
