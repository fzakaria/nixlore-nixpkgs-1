From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c64-debugger: fix build
Date: Sun, 29 Dec 2024 08:13:55 +0000
Message-ID: <369021.patch.cb5df10da172@nixpkgs.nixlore.dev>
In-Reply-To: <369021@nixpkgs.nixlore.dev>
References: <369021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369021/commits/cb5df10da172e1ee1e5ed1ca5b427dd9f8dcb82f
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c6/c64-debugger/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/c6/c64-debugger/package.nix b/pkgs/by-name/c6/c64-debugger/package.nix
index a39e0d274167..bb13dd188b3e 100644
--- a/pkgs/by-name/c6/c64-debugger/package.nix
+++ b/pkgs/by-name/c6/c64-debugger/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
   src = fetchgit {
     url = "https://git.code.sf.net/p/c64-debugger/code";
     rev = "f97772e3f5c8b4fa99e8ed212ed1c4cb1e2389f1";
-    sha256 = "sha256-3SR73AHQlYSEYpJLtQ/aJ1UITZGq7aA9tQKxBsn/yuc=";
+    hash = "sha256-3SR73AHQlYSEYpJLtQ/aJ1UITZGq7aA9tQKxBsn/yuc=";
   };
 
   buildInputs = [
@@ -85,10 +85,19 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  env = {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=narrowing"
+      "-Wno-error=implicit-function-declaration"
+      "-Wno-error=int-conversion"
+      "-Wno-error=incompatible-pointer-types"
+    ];
+  };
+
+  meta = {
     homepage = "https://sourceforge.net/projects/c64-debugger";
     description = "Commodore 64, Atari XL/XE and NES code and memory debugger that works in real time";
-    license = with licenses; [
+    license = with lib.licenses; [
       gpl3Only # c64-debugger
       mit # MTEngine
       # emulators included in c64-debugger
@@ -96,7 +105,7 @@ stdenv.mkDerivation {
       gpl2 # nestopiaue
     ];
     mainProgram = "c64debugger";
-    maintainers = [ maintainers.detegr ];
-    platforms = platforms.linux;
+    maintainers = [ lib.maintainers.detegr ];
+    platforms = lib.platforms.linux;
   };
 }
