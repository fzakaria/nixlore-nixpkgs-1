From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/96] python313Packages.aiohasupervisor: 0.2.2b5 -> 0.3.0
Date: Wed, 05 Feb 2025 19:50:43 +0000
Message-ID: <379685.patch.93f8a5ce0cbc@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/93f8a5ce0cbc77e1dbadb11184d137e890f66b31
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant-libs/python-supervisor-client/releases/tag/0.3.0
---
 .../python-modules/aiohasupervisor/default.nix     | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiohasupervisor/default.nix b/pkgs/development/python-modules/aiohasupervisor/default.nix
index 500f3a848418..91f9a5229160 100644
--- a/pkgs/development/python-modules/aiohasupervisor/default.nix
+++ b/pkgs/development/python-modules/aiohasupervisor/default.nix
@@ -3,7 +3,7 @@
   aiohttp,
   aioresponses,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   mashumaro,
   orjson,
   pytest-aiohttp,
@@ -17,18 +17,21 @@
 
 buildPythonPackage rec {
   pname = "aiohasupervisor";
-  version = "0.2.2b5";
+  version = "0.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-EFVhR7L+1SVzXO4UpDrXA1EuPdeew55CV4ykO3K5BFI=";
+  src = fetchFromGitHub {
+    owner = "home-assistant-libs";
+    repo = "python-supervisor-client";
+    tag = version;
+    hash = "sha256-72YRaTlgRJ8liQ1q+Hx1iCG8Av7wWk61t306fYT9gss=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${version}"' \
       --replace-fail "setuptools~=68.0.0" "setuptools>=68.0.0" \
       --replace-fail "wheel~=0.40.0" "wheel>=0.40.0"
   '';
@@ -56,6 +59,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "aiohasupervisor" ];
 
   meta = {
+    changelog = "https://github.com/home-assistant-libs/python-supervisor-client/releases/tag/${src.tag}";
     description = "Client for Home Assistant Supervisor";
     homepage = "https://github.com/home-assistant-libs/python-supervisor-client";
     license = lib.licenses.asl20;
