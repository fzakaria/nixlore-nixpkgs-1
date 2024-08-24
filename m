From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-datemath: 1.5.5 -> 3.0.1
Date: Sat, 24 Aug 2024 07:05:28 +0000
Message-ID: <336963.patch.debdc91d5c08@nixpkgs.nixlore.dev>
In-Reply-To: <336963@nixpkgs.nixlore.dev>
References: <336963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336963/commits/debdc91d5c08fffd951d8ba9b95f017bafe908de
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-datemath/default.nix               | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/python-datemath/default.nix b/pkgs/development/python-modules/python-datemath/default.nix
index 4c2215602fff..dbe968a8f01f 100644
--- a/pkgs/development/python-modules/python-datemath/default.nix
+++ b/pkgs/development/python-modules/python-datemath/default.nix
@@ -6,11 +6,13 @@
   fetchpatch,
   pythonOlder,
   pytestCheckHook,
+  freezegun,
+  pytz,
 }:
 
 buildPythonPackage rec {
   pname = "python-datemath";
-  version = "1.5.5";
+  version = "3.0.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -18,30 +20,28 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "nickmaccarthy";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-WVWGhyBguE1+KEMQu0N5QxO7IC4rPEJ/2L3VWUCQNi4=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-BL+F2oHM49QiwV1/rjXz3wLp+EaTfmc5tAdlsGKq8ag=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "remove-unittest2.patch";
-      url = "https://github.com/nickmaccarthy/python-datemath/commit/781daa0241ed327d5f211f3b62f553f3ee3d86e0.patch";
-      hash = "sha256-WD6fuDaSSNXgYWoaUexiWnofCzEZzercEUlqTvOUT5I=";
-    })
-  ];
-
-  propagatedBuildInputs = [ arrow ];
+  dependencies = [ arrow ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  checkInputs = [
+    freezegun
+    pytz
+  ];
+
   pytestFlagsArray = [ "tests.py" ];
 
   pythonImportsCheck = [ "datemath" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python module to emulate the date math used in SOLR and Elasticsearch";
     homepage = "https://github.com/nickmaccarthy/python-datemath";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ fab ];
+     changelog = "https://github.com/nickmaccarthy/python-datemath/blob/v${version}/CHANGELOG.md";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
