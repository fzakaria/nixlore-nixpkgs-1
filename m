From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frogmouth: Fix error: tree-sitter0_21-0.21.3 not supported for interpreter python3.12
Date: Wed, 31 Jul 2024 10:33:55 +0000
Message-ID: <331254.patch.6fcde600e02f@nixpkgs.nixlore.dev>
In-Reply-To: <331254@nixpkgs.nixlore.dev>
References: <331254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331254/commits/6fcde600e02f0e008b780244ffb8fcd884762e32
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/frogmouth/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/text/frogmouth/default.nix b/pkgs/tools/text/frogmouth/default.nix
index 8a93e86be66c..5fc3ca44120b 100644
--- a/pkgs/tools/text/frogmouth/default.nix
+++ b/pkgs/tools/text/frogmouth/default.nix
@@ -1,8 +1,11 @@
-{ lib
-, python3
-, fetchFromGitHub
+{
+  lib,
+  python311,
+  fetchFromGitHub,
 }:
-
+let
+  python3 = python311;
+in
 python3.pkgs.buildPythonApplication rec {
   pname = "frogmouth";
   version = "0.9.1";
@@ -15,9 +18,7 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-0fcCON/M9JklE7X9aRfzTkEFG4ckJqLoQlYCSrWHHGQ=";
   };
 
-  nativeBuildInputs = [
-    python3.pkgs.poetry-core
-  ];
+  build-system = with python3.pkgs; [ poetry-core ];
 
   propagatedBuildInputs = with python3.pkgs; [
     httpx
