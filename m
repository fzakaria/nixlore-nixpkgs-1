From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/25] Avoid top-level `with ...;` in pkgs/tools/networking/pirate-get/default.nix
Date: Tue, 26 Mar 2024 19:01:12 +0000
Message-ID: <299278.patch.674782110e0d@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/674782110e0dd38bb6d968f0ed7f4b85ae0d4bf5
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/pirate-get/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/pirate-get/default.nix b/pkgs/tools/networking/pirate-get/default.nix
index 5a28858621b0..264cc5b31bb4 100644
--- a/pkgs/tools/networking/pirate-get/default.nix
+++ b/pkgs/tools/networking/pirate-get/default.nix
@@ -1,6 +1,13 @@
 { lib, python3Packages, fetchPypi }:
 
-with python3Packages;
+let
+  inherit (python3Packages)
+    buildPythonApplication
+    colorama
+    pyperclip
+    veryprettytable
+    ;
+in
 
 buildPythonApplication rec {
   pname = "pirate-get";
