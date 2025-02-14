From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shot-scraper: 1.4 -> 1.6
Date: Fri, 14 Feb 2025 16:38:37 +0000
Message-ID: <382093.patch.44707ca6b8da@nixpkgs.nixlore.dev>
In-Reply-To: <382093@nixpkgs.nixlore.dev>
References: <382093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382093/commits/44707ca6b8da573e9201a7992ea6065a221870f8
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shot-scraper/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sh/shot-scraper/package.nix b/pkgs/by-name/sh/shot-scraper/package.nix
index f5a9a2f7ff5e..be4771b3c171 100644
--- a/pkgs/by-name/sh/shot-scraper/package.nix
+++ b/pkgs/by-name/sh/shot-scraper/package.nix
@@ -1,19 +1,21 @@
 {
   lib,
   python3,
-  fetchPypi,
+  fetchFromGitHub,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "shot-scraper";
-  version = "1.4";
+  version = "1.6";
   format = "setuptools";
 
   disabled = python3.pkgs.pythonOlder "3.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-hPzOwvTQAFs9IQRkq/uw+pHv5ZP5XU3Zn605SL8udPA=";
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "shot-scraper";
+    tag = version;
+    hash = "sha256-3FU9UH0dQcRgYydtyo+p0fPBPtW47YFIKh13dJiQwfA=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
