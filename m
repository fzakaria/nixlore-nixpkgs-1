From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.youtube-transcript-api: unbreak, switch to poetry, add missing dependencies
Date: Thu, 06 Feb 2025 12:24:43 +0000
Message-ID: <379820.patch.d227d8481567@nixpkgs.nixlore.dev>
In-Reply-To: <379820@nixpkgs.nixlore.dev>
References: <379820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379820/commits/d227d84815671fa1cec347d33e956df1300a8bfb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../youtube-transcript-api/default.nix          | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/youtube-transcript-api/default.nix b/pkgs/development/python-modules/youtube-transcript-api/default.nix
index a26d5f9ca60b..80c913d9f130 100644
--- a/pkgs/development/python-modules/youtube-transcript-api/default.nix
+++ b/pkgs/development/python-modules/youtube-transcript-api/default.nix
@@ -2,6 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  poetry-core,
+  defusedxml,
   requests,
   mock,
   httpretty,
@@ -12,18 +14,27 @@
 buildPythonPackage rec {
   pname = "youtube-transcript-api";
   version = "0.6.3";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "jdepoix";
-    repo = pname;
+    repo = "youtube-transcript-api";
     tag = "v${version}";
     hash = "sha256-ZoF9BOQLrq2GVCZ98I8C9qouUhwZKEPp0zlTAqyEoYk=";
   };
 
-  propagatedBuildInputs = [ requests ];
+  build-system = [ poetry-core ];
+
+  pythonRelaxDeps = [
+    "defusedxml"
+  ];
+
+  dependencies = [
+    defusedxml
+    requests
+  ];
 
   nativeCheckInputs = [
     mock
