From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.devialet: 1.4.5 -> 1.5.0
Date: Wed, 25 Dec 2024 21:05:32 +0000
Message-ID: <368192.patch.91617649fdcf@nixpkgs.nixlore.dev>
In-Reply-To: <368192@nixpkgs.nixlore.dev>
References: <368192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368192/commits/91617649fdcf73d9dfd21303cd295024547a48af
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fwestenberg/devialet/compare/refs/tags/v1.4.5...v1.5.0

Changelog: https://github.com/fwestenberg/devialet/releases/tag/v1.5.0
---
 pkgs/development/python-modules/devialet/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/devialet/default.nix b/pkgs/development/python-modules/devialet/default.nix
index a9490581ce34..950781ad3ca1 100644
--- a/pkgs/development/python-modules/devialet/default.nix
+++ b/pkgs/development/python-modules/devialet/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   aiohttp,
+  async-upnp-client,
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
@@ -9,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "devialet";
-  version = "1.4.5";
+  version = "1.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,12 +19,15 @@ buildPythonPackage rec {
     owner = "fwestenberg";
     repo = "devialet";
     rev = "refs/tags/v${version}";
-    hash = "sha256-oGa5tRCJAWBg/877UmmXnX7fkFLoxhyuG6gpXmyhRKo=";
+    hash = "sha256-FM6nZFkny3+LJYK5eUmg1VQag5jqCvmUKBlhTXrCosA=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ aiohttp ];
+  dependencies = [
+    aiohttp
+    async-upnp-client
+  ];
 
   # Module has no tests
   doCheck = false;
