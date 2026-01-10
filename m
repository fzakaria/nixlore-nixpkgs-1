From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.datasketch: init at 1.9.0
Date: Sat, 10 Jan 2026 12:53:16 +0000
Message-ID: <424318.r3646798032@nixpkgs.nixlore.dev>
In-Reply-To: <424318@nixpkgs.nixlore.dev>
References: <424318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424318#pullrequestreview-3646798032
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The newest version is 1.8.0 and it requires some changes, among others `pybloomfilter3` will need to be packaged. Here are my incomplete changes if you're still interested in packaging this:

```diff
diff --git a/pkgs/development/python-modules/datasketch/default.nix b/pkgs/development/python-modules/datasketch/default.nix
index 48aa1b2b3c6a..12b52daaba11 100644
--- a/pkgs/development/python-modules/datasketch/default.nix
+++ b/pkgs/development/python-modules/datasketch/default.nix
@@ -2,33 +2,36 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  hatchling,
   numpy,
   scipy,
+  pybloomfilter3,
   cassandra-driver,
   redis,
   motor,
   pytestCheckHook,
   aiounittest,
+  pytest-rerunfailures,
 }:
 
 buildPythonPackage rec {
   pname = "datasketch";
-  version = "1.6.5";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ekzhu";
     repo = "datasketch";
     tag = "v${version}";
-    hash = "sha256-jq2X5KEkakBV+xTfNcj417RX5FmtueF4UWn5q9NMFGA=";
+    hash = "sha256-YyB4dGPGBX9C8l6ogT1JXlfY8/s+TooCUbEgY9qpzik=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
     numpy
     scipy
+    pybloomfilter3
   ];
 
   optional-dependencies = rec {
@@ -43,6 +46,7 @@ buildPythonPackage rec {
     aiounittest
     redis
     motor
+    pytest-rerunfailures
   ];
 
   disabledTestPaths = [
```
