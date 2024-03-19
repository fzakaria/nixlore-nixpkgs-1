From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/67] Avoid top-level `with ...;` in pkgs/development/tools/rdbtools/default.nix
Date: Tue, 19 Mar 2024 23:08:13 +0000
Message-ID: <297289.patch.3e434dc5bda9@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/3e434dc5bda9f53a80d8d9a0a3c895ebc314f198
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
