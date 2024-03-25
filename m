From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] Avoid top-level `with ...;` in pkgs/development/tools/rdbtools/default.nix
Date: Mon, 25 Mar 2024 21:35:04 +0000
Message-ID: <299022.patch.d143ce4dd1db@nixpkgs.nixlore.dev>
In-Reply-To: <299022@nixpkgs.nixlore.dev>
References: <299022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299022/commits/d143ce4dd1db5be1ad3926ecd40528b12f604642
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rdbtools/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/rdbtools/default.nix b/pkgs/development/tools/rdbtools/default.nix
index 40cbce35ba3f..4eace65f3a41 100644
--- a/pkgs/development/tools/rdbtools/default.nix
+++ b/pkgs/development/tools/rdbtools/default.nix
@@ -1,6 +1,9 @@
 { lib, python, fetchPypi }:
 
-with python.pkgs;
+let
+  inherit (lib) licenses maintainers;
+  inherit (python.pkgs) buildPythonApplication python-lzf redis;
+in
 
 buildPythonApplication rec {
   pname = "rdbtools";
@@ -16,7 +19,7 @@ buildPythonApplication rec {
   # No tests in published package
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Parse Redis dump.rdb files, Analyze Memory, and Export Data to JSON";
     homepage = "https://github.com/sripathikrishnan/redis-rdb-tools";
     license = licenses.mit;
