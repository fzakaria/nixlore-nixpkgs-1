From: "Jeffrey Harmon" <contact@jeffreyharmon.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdtoolkit_4: 4.2.2 -> 4.3.1
Date: Fri, 06 Sep 2024 01:46:27 +0000
Message-ID: <339950.patch.a9421be2926f@nixpkgs.nixlore.dev>
In-Reply-To: <339950@nixpkgs.nixlore.dev>
References: <339950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339950/commits/a9421be2926f1790e53db4ed877ed09dad4c3674
X-GitHub-Login: squarepear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdtoolkit_4/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gd/gdtoolkit_4/package.nix b/pkgs/by-name/gd/gdtoolkit_4/package.nix
index 0f54bd3385ed..13735386293b 100644
--- a/pkgs/by-name/gd/gdtoolkit_4/package.nix
+++ b/pkgs/by-name/gd/gdtoolkit_4/package.nix
@@ -24,13 +24,13 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "gdtoolkit";
-  version = "4.2.2";
+  version = "4.3.1";
 
   src = fetchFromGitHub {
     owner = "Scony";
     repo = "godot-gdscript-toolkit";
     rev = version;
-    hash = "sha256-SvEKKuDnfxV+5AArg5ssrQzgIwRITdek4KYEs3d0n4Y=";
+    hash = "sha256-XK6s/WnbTzjCAtV8dbRPLe5olpKUglPLQdttRRMvX70=";
   };
 
   disabled = python.pythonOlder "3.7";
@@ -50,12 +50,12 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   preCheck = ''
-      # The tests want to run the installed executables
-      export PATH=$out/bin:$PATH
+    # The tests want to run the installed executables
+    export PATH=$out/bin:$PATH
 
-      # gdtoolkit tries to write cache variables to $HOME/.cache
-      export HOME=$TMP
-    '';
+    # gdtoolkit tries to write cache variables to $HOME/.cache
+    export HOME=$TMP
+  '';
 
   # The tests are not working on NixOS
   disabledTestPaths = [
