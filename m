From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/31] ztags: move zig pin to top-level
Date: Sat, 27 Apr 2024 17:22:52 +0000
Message-ID: <307268.patch.bd54bc520c99@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/bd54bc520c9927d489ae0eafdc961abeeac438ae
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/ztags/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix               | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/misc/ztags/default.nix b/pkgs/development/tools/misc/ztags/default.nix
index 25010cc0cc67..d599da435efd 100644
--- a/pkgs/development/tools/misc/ztags/default.nix
+++ b/pkgs/development/tools/misc/ztags/default.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , scdoc
-, zig_0_11
+, zig
 }:
 
 stdenv.mkDerivation {
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     scdoc
-    zig_0_11.hook
+    zig.hook
   ];
 
   postInstall = ''
@@ -31,6 +31,6 @@ stdenv.mkDerivation {
     license = licenses.mit;
     maintainers = with maintainers; [ figsoda ];
     mainProgram = "ztags";
-    inherit (zig_0_11.meta) platforms;
+    inherit (zig.meta) platforms;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d393162931c..1182a62af909 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19977,7 +19977,9 @@ with pkgs;
 
   zon2nix = callPackage ../tools/nix/zon2nix { };
 
-  ztags = callPackage ../development/tools/misc/ztags { };
+  ztags = callPackage ../development/tools/misc/ztags {
+    zig = zig_0_11;
+  };
 
   ### DEVELOPMENT / LIBRARIES
 
