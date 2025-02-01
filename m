From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python312Packages.pysigma-backend-elasticsearch: migrate to pytest-cov-stub
Date: Sat, 01 Feb 2025 08:21:47 +0000
Message-ID: <378470.patch.f23319eb8d64@nixpkgs.nixlore.dev>
In-Reply-To: <378470@nixpkgs.nixlore.dev>
References: <378470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378470/commits/f23319eb8d64e87982c19ae0bbdcd0a5d334aac7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pysigma-backend-elasticsearch/default.nix            | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-elasticsearch/default.nix b/pkgs/development/python-modules/pysigma-backend-elasticsearch/default.nix
index 02f8969bd400..b1cecd44d086 100644
--- a/pkgs/development/python-modules/pysigma-backend-elasticsearch/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-elasticsearch/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   poetry-core,
   pysigma,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
   requests,
@@ -23,16 +24,12 @@ buildPythonPackage rec {
     hash = "sha256-qIP+TP6lzviEAunYge/SIZQ6PI0EFnJo64FVpPmkdLY=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail " --cov=sigma --cov-report term --cov-report xml:cov.xml" ""
-  '';
-
   build-system = [ poetry-core ];
 
   dependencies = [ pysigma ];
 
   nativeCheckInputs = [
+    pytest-cov-stub
     pytestCheckHook
     requests
   ];
@@ -50,7 +47,7 @@ buildPythonPackage rec {
     description = "Library to support Elasticsearch for pySigma";
     homepage = "https://github.com/SigmaHQ/pySigma-backend-elasticsearch";
     changelog = "https://github.com/SigmaHQ/pySigma-backend-elasticsearch/releases/tag/v${version}";
-    license = with licenses; [ lgpl21Only ];
+    license = licenses.lgpl21Only;
     maintainers = with maintainers; [ fab ];
   };
 }
