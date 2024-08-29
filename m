From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python3Packages.weblate-schemas: use pyroject = true
Date: Thu, 29 Aug 2024 16:18:16 +0000
Message-ID: <338217.patch.9579733077da@nixpkgs.nixlore.dev>
In-Reply-To: <338217@nixpkgs.nixlore.dev>
References: <338217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338217/commits/9579733077da922d99aa5142f4521c2efe848a3d
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weblate-schemas/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/weblate-schemas/default.nix b/pkgs/development/python-modules/weblate-schemas/default.nix
index 728612b8a103..1fff774c1715 100644
--- a/pkgs/development/python-modules/weblate-schemas/default.nix
+++ b/pkgs/development/python-modules/weblate-schemas/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   fqdn,
   jsonschema,
   rfc3987,
@@ -13,12 +14,16 @@ buildPythonPackage rec {
   pname = "weblate-schemas";
   version = "2024.1";
 
+  pyproject = true;
+
   src = fetchPypi {
     pname = "weblate_schemas";
     inherit version;
     hash = "sha256-nYPLD3VDO1Z97HI79J6Yjj3bWp1xKB79FWPCW146iz4=";
   };
 
+  build-system = [ setuptools ];
+
   dependencies = [
     fqdn
     jsonschema
@@ -33,6 +38,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Schemas used by Weblate";
     homepage = "https://github.com/WeblateOrg/weblate_schemas";
+    changelog = "https://github.com/WeblateOrg/weblate_schemas/blob/${version}/CHANGES.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ erictapen ];
   };
