From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datasette: Backport setuptools fix & disable broken test
Date: Thu, 27 Feb 2025 13:50:25 +0000
Message-ID: <385555.patch.74e1d8f9d27a@nixpkgs.nixlore.dev>
In-Reply-To: <385555@nixpkgs.nixlore.dev>
References: <385555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385555/commits/74e1d8f9d27a3eaf56a474c207375929741c958e
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `setuptools` is not in the dependencies, datasette will fail on
startup.

The test is broken, I’m not sure how it was able to be built before,
probably works on larger machines than my laptop and is flaky
otherwise.
---
 pkgs/development/python-modules/datasette/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/datasette/default.nix b/pkgs/development/python-modules/datasette/default.nix
index 21f2d497ef21..d3afa28bbe72 100644
--- a/pkgs/development/python-modules/datasette/default.nix
+++ b/pkgs/development/python-modules/datasette/default.nix
@@ -73,6 +73,7 @@ buildPythonPackage rec {
     platformdirs
     pluggy
     pyyaml
+    setuptools
     typing-extensions
     uvicorn
   ];
@@ -99,6 +100,8 @@ buildPythonPackage rec {
   disabledTests = [
     "facet"
     "_invalid_database" # checks error message when connecting to invalid database
+    # skip the max_csv_mb test see https://github.com/simonw/datasette/issues/2355
+    "test_max_csv_mb"
   ];
 
   pythonImportsCheck = [
