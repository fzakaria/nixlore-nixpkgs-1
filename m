From: "purepani" <pani0028@umn.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchNpmRegistry: init
Date: Tue, 07 May 2024 05:08:52 +0000
Message-ID: <309740.patch.4452db7ce3e8@nixpkgs.nixlore.dev>
In-Reply-To: <309740@nixpkgs.nixlore.dev>
References: <309740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309740/commits/4452db7ce3e8cf7661c86802aad59808ffd72e8c
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fetchnpmregistry/default.nix              | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/build-support/fetchnpmregistry/default.nix

diff --git a/pkgs/build-support/fetchnpmregistry/default.nix b/pkgs/build-support/fetchnpmregistry/default.nix
new file mode 100644
index 000000000000..329d7bc9fdda
--- /dev/null
+++ b/pkgs/build-support/fetchnpmregistry/default.nix
@@ -0,0 +1,23 @@
+# `fetchPypi` function for fetching artifacts from PyPI.
+{ fetchurl
+, lib
+}:
+let
+  calculateUrl = { pname, version, workspace }:
+    let
+      endpoint =
+        if workspace != "" then "${workspace}/${pname}/-/${pname}-${version}"
+        else "${pname}/-/${pname}-${version}";
+    in
+    "https://registry.npmjs.org/${endpoint}.tgz";
+in
+lib.makeOverridable ({ pname
+                     , version
+                     , workspace ? ""
+                     , hash
+                     , ...
+                     }@args:
+let
+  url = calculateUrl { inherit pname version workspace; };
+in
+fetchurl { inherit url hash; } // args)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c526f939d01d..c500f042731a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1239,6 +1239,8 @@ with pkgs;
 
   fetchgx = callPackage ../build-support/fetchgx { };
 
+  fetchNpmRegistry = callPackage ../build-support/fetchnpmregistry { };
+
   fetchPypi = callPackage ../build-support/fetchpypi { };
 
   fetchPypiLegacy = callPackage ../build-support/fetchpypilegacy { };
