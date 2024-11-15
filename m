From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-smarttub: 0.0.37 -> 0.0.38
Date: Fri, 15 Nov 2024 17:19:15 +0000
Message-ID: <356227.patch.0b7bc36915b0@nixpkgs.nixlore.dev>
In-Reply-To: <356227@nixpkgs.nixlore.dev>
References: <356227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356227/commits/0b7bc36915b04a7f8f14731789f065f828186e5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mdz/python-smarttub/releases/tag/v0.0.38
---
 .../python-smarttub/default.nix               | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/python-smarttub/default.nix b/pkgs/development/python-modules/python-smarttub/default.nix
index 928dd5f4a2a2..a79b3d75b38b 100644
--- a/pkgs/development/python-modules/python-smarttub/default.nix
+++ b/pkgs/development/python-modules/python-smarttub/default.nix
@@ -10,23 +10,26 @@
   pytestCheckHook,
   python-dateutil,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "python-smarttub";
-  version = "0.0.37";
-  format = "setuptools";
+  version = "0.0.38";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "mdz";
-    repo = pname;
+    repo = "python-smarttub";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Dy7Nsq3qhVWb9W6ledD+Gq3fMQ/qLsxGmTBB+AQ5IZc=";
+    hash = "sha256-ErGBOO5aes4Avmt2M6rkZPmjwsCMZdNnLhMDYhlULzU=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiohttp
     inflection
     pyjwt
@@ -39,14 +42,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "pyjwt~=2.1.0" "pyjwt>=2.1.0"
-  '';
-
   pythonImportsCheck = [ "smarttub" ];
 
   meta = with lib; {
+    changelog = "https://github.com/mdz/python-smarttub/releases/tag/v${version}";
     description = "Python API for SmartTub enabled hot tubs";
     homepage = "https://github.com/mdz/python-smarttub";
     license = with licenses; [ mit ];
