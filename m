From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] python311Packages.python-cinderclient: enable manpages
Date: Fri, 30 Aug 2024 21:20:19 +0000
Message-ID: <338474.patch.d725bdcf0dca@nixpkgs.nixlore.dev>
In-Reply-To: <338474@nixpkgs.nixlore.dev>
References: <338474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338474/commits/d725bdcf0dca08e9c660458b9b59520ec6b5b2ff
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-cinderclient/default.nix    | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/python-cinderclient/default.nix b/pkgs/development/python-modules/python-cinderclient/default.nix
index cad6609e3c78..92e896e3ff65 100644
--- a/pkgs/development/python-modules/python-cinderclient/default.nix
+++ b/pkgs/development/python-modules/python-cinderclient/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   ddt,
   keystoneauth1,
+  openstackdocstheme,
   oslo-i18n,
   oslo-serialization,
   oslo-utils,
@@ -11,9 +12,11 @@
   requests,
   prettytable,
   pythonOlder,
+  reno,
   requests-mock,
   setuptools,
   simplejson,
+  sphinxHook,
   stestr,
   stevedore,
 }:
@@ -30,6 +33,14 @@ buildPythonPackage rec {
     hash = "sha256-P+/eJoJS5S4w/idz9lgienjG3uN4/LEy0xyG5uybojg=";
   };
 
+  nativeBuildInputs = [
+    openstackdocstheme
+    reno
+    sphinxHook
+  ];
+
+  sphinxBuilders = [ "man" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
