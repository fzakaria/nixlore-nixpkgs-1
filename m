From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/31] zf: move zig pin to top-level
Date: Sat, 27 Apr 2024 17:22:44 +0000
Message-ID: <307268.patch.f0f84b662a98@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/f0f84b662a98d3dfdd52ae5f8d63cc37a2ddadce
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zf/default.nix  | 4 ++--
 pkgs/top-level/all-packages.nix | 4 +++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/zf/default.nix b/pkgs/tools/misc/zf/default.nix
index 402fbbb5f697..ef8b91c1424d 100644
--- a/pkgs/tools/misc/zf/default.nix
+++ b/pkgs/tools/misc/zf/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , installShellFiles
 , testers
-, zig_0_11
+, zig
 , callPackage
 }:
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
-    zig_0_11.hook
+    zig.hook
   ];
 
   postPatch = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 546a9d953a9c..5270e65d6882 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41058,7 +41058,9 @@ with pkgs;
 
   duden = python3Packages.toPythonApplication python3Packages.duden;
 
-  zf = callPackage ../tools/misc/zf { };
+  zf = callPackage ../tools/misc/zf {
+    zig = zig_0_11;
+  };
 
   isolate = callPackage ../tools/security/isolate { };
 
