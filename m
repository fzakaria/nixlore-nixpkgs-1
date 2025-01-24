From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tracy: reformat
Date: Fri, 24 Jan 2025 09:21:27 +0000
Message-ID: <376341.patch.54856a128dcf@nixpkgs.nixlore.dev>
In-Reply-To: <376341@nixpkgs.nixlore.dev>
References: <376341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376341/commits/54856a128dcfac8fee13b34995bdb7a000d5c649
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6494c1d470c6ccb9e565398d2b1c44f27b5b10d9)
---
 pkgs/by-name/tr/tracy/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
index edeefc4d72a4..10cb8d442a15 100644
--- a/pkgs/by-name/tr/tracy/package.nix
+++ b/pkgs/by-name/tr/tracy/package.nix
@@ -28,12 +28,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-DN1ExvQ5wcIUyhMAfiakFbZkDsx+5l8VMtYGvSdboPA=";
   };
 
-  patches =
-    lib.optionals
-      (stdenv.hostPlatform.isDarwin && !(lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11"))
-      [
-        ./0001-remove-unifiedtypeidentifiers-framework
-      ];
+  patches = lib.optionals (
+    stdenv.hostPlatform.isDarwin && !(lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11")
+  ) [ ./0001-remove-unifiedtypeidentifiers-framework ];
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -126,7 +123,6 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Real time, nanosecond resolution, remote telemetry frame profiler for games and other applications";
     homepage = "https://github.com/wolfpld/tracy";
-    platforms = platforms.linux ++ platforms.darwin;
     license = licenses.bsd3;
     mainProgram = "tracy";
     maintainers = with maintainers; [
@@ -134,5 +130,6 @@ stdenv.mkDerivation rec {
       nagisa
       paveloom
     ];
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
