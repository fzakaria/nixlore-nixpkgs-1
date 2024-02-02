From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] parsedmarc: Fix runtime errors
Date: Fri, 02 Feb 2024 16:58:52 +0000
Message-ID: <285840.patch.4e4d5bff6953@nixpkgs.nixlore.dev>
In-Reply-To: <285840@nixpkgs.nixlore.dev>
References: <285840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285840/commits/4e4d5bff6953bfeb74086a5bfde27d22d49a65d3
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

parsedmarc has been broken for a while, since the elasticsearch python
packages were upgraded past its supported versions. To fix this, pin
the versions locally.
---
 .../python-modules/parsedmarc/default.nix     | 29 +++++++++++++++----
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
index ac859c0c825f..48d5b2d488c2 100644
--- a/pkgs/development/python-modules/parsedmarc/default.nix
+++ b/pkgs/development/python-modules/parsedmarc/default.nix
@@ -1,3 +1,24 @@
+{ pythonPackages }:
+let
+  packages = pythonPackages.overrideScope (final: prev: {
+    elasticsearch = prev.elasticsearch.overridePythonAttrs (oldAttrs: rec {
+      version = "7.13.1";
+      src = oldAttrs.src.override {
+        inherit version;
+        sha256 = "d6bcca0b2e5665d08e6fe6fadc2d4d321affd76ce483603078fc9d3ccd2bc0f9";
+      };
+    });
+    elasticsearch-dsl = prev.elasticsearch-dsl.overridePythonAttrs (oldAttrs: rec {
+      version = "7.4.0";
+      src = oldAttrs.src.override {
+        inherit version;
+        sha256 = "c4a7b93882918a413b63bed54018a1685d7410ffd8facbc860ee7fd57f214a6d";
+      };
+    });
+  });
+in
+packages.callPackage (
+
 { lib
 , azure-identity
 , azure-monitor-ingestion
@@ -50,12 +71,6 @@ buildPythonPackage rec {
     hash = "sha256-ibxSp1M85WngQKdjlRC4JvLxn0rEn9oVkid/V4iD6zY=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "elasticsearch<7.14.0" "elasticsearch" \
-      --replace "elasticsearch-dsl==7.4.0" "elasticsearch-dsl"
-  '';
-
   nativeBuildInputs = [
     hatchling
   ];
@@ -110,3 +125,5 @@ buildPythonPackage rec {
     mainProgram = "parsedmarc";
   };
 }
+
+) {}
