From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/31] minizign: move zig pin to top-level
Date: Sat, 27 Apr 2024 17:22:56 +0000
Message-ID: <307268.patch.1e29bf724ad4@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/1e29bf724ad407d7311c7824248691227860217c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/minizign/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix          | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/minizign/default.nix b/pkgs/tools/security/minizign/default.nix
index a5fd19405a37..45f4ae688558 100644
--- a/pkgs/tools/security/minizign/default.nix
+++ b/pkgs/tools/security/minizign/default.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, zig_0_11
+, zig
 }:
 
 stdenv.mkDerivation {
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [
-    zig_0_11.hook
+    zig.hook
   ];
 
   meta = with lib; {
@@ -25,6 +25,6 @@ stdenv.mkDerivation {
     license = licenses.isc;
     maintainers = with maintainers; [ figsoda ];
     mainProgram = "minizign";
-    inherit (zig_0_11.meta) platforms;
+    inherit (zig.meta) platforms;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d759a6349d2e..f39818f22a01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9992,7 +9992,9 @@ with pkgs;
 
   ministat = callPackage ../tools/misc/ministat { };
 
-  minizign = callPackage ../tools/security/minizign { };
+  minizign = callPackage ../tools/security/minizign {
+    zig = zig_0_11;
+  };
 
   mitm6 = callPackage ../tools/security/mitm6 { };
 
