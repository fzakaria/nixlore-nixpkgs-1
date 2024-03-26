From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] Avoid top-level `with ...;` in pkgs/tools/misc/noteshrink/default.nix
Date: Tue, 26 Mar 2024 19:01:21 +0000
Message-ID: <299278.patch.3c109ab20fe8@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/3c109ab20fe8b6183b16dcda675a061fb8f34114
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/noteshrink/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/noteshrink/default.nix b/pkgs/tools/misc/noteshrink/default.nix
index 4c76c332645f..2eeaf1cc01be 100644
--- a/pkgs/tools/misc/noteshrink/default.nix
+++ b/pkgs/tools/misc/noteshrink/default.nix
@@ -1,6 +1,13 @@
 { lib, fetchFromGitHub, python3, imagemagick }:
 
-with python3.pkgs;
+let
+  inherit (python3.pkgs)
+    buildPythonApplication
+    numpy
+    pillow
+    scipy
+    ;
+in
 
 buildPythonApplication rec {
   pname = "noteshrink";
