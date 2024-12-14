From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrokey-app2: 2.3.2 -> 2.3.3
Date: Sat, 14 Dec 2024 16:39:20 +0000
Message-ID: <365211.patch.2da12d7e2fa7@nixpkgs.nixlore.dev>
In-Reply-To: <365211@nixpkgs.nixlore.dev>
References: <365211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365211/commits/2da12d7e2fa77f6f8d9ad5f8c27cffa312119f0a
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Nitrokey/nitrokey-app2/releases/tag/v2.3.3

Co-authored-by: Nicolas Benes <nbenes.gh@xandea.de>
---
 pkgs/tools/security/nitrokey-app2/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
index cf35d606189a..e2759b5e6e36 100644
--- a/pkgs/tools/security/nitrokey-app2/default.nix
+++ b/pkgs/tools/security/nitrokey-app2/default.nix
@@ -10,7 +10,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "nitrokey-app2";
-  version = "2.3.2";
+  version = "2.3.3";
   pyproject = true;
 
   disabled = python3.pythonOlder "3.9";
@@ -18,8 +18,8 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "Nitrokey";
     repo = "nitrokey-app2";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-ekVf9ZuLqx7SuiD21iV5c60r7E8kk4jKoYM/T02ETrI=";
+    tag = "v${version}";
+    hash = "sha256-BbgP4V0cIctY/oR4/1r1MprkIn+5oyHeFiOQQQ71mNU=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
@@ -34,7 +34,6 @@ python3.pkgs.buildPythonApplication rec {
   propagatedBuildInputs = with python3.pkgs; [
     nitrokey
     pyside6
-    qt-material
     usb-monitor
   ];
 
