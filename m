From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/25] Avoid top-level `with ...;` in pkgs/tools/misc/csvs-to-sqlite/default.nix
Date: Tue, 26 Mar 2024 19:01:24 +0000
Message-ID: <299278.patch.2e5a886ae6a6@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/2e5a886ae6a67ea5398b7a93018e20ce5f649a61
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/csvs-to-sqlite/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/csvs-to-sqlite/default.nix b/pkgs/tools/misc/csvs-to-sqlite/default.nix
index 28537e9631ea..e3e4ec951556 100644
--- a/pkgs/tools/misc/csvs-to-sqlite/default.nix
+++ b/pkgs/tools/misc/csvs-to-sqlite/default.nix
@@ -1,6 +1,21 @@
 { lib, python3, fetchFromGitHub, fetchpatch }:
 
-with python3.pkgs; buildPythonApplication rec {
+let
+  inherit (python3.pkgs)
+    buildPythonApplication
+    click
+    cogapp
+    dateparser
+    pandas
+    py-lru-cache
+    pytestCheckHook
+    pythonRelaxDepsHook
+    setuptools
+    six
+    ;
+in
+
+buildPythonApplication rec {
   pname = "csvs-to-sqlite";
   version = "1.3";
   format = "setuptools";
