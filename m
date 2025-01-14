From: "Thomas Gebert" <thomas@gebert.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bigpemu: 1.17 -> 1.18, fix metadata
Date: Tue, 14 Jan 2025 21:49:36 +0000
Message-ID: <373863.patch.54e699dd67e2@nixpkgs.nixlore.dev>
In-Reply-To: <373863@nixpkgs.nixlore.dev>
References: <373863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373863/commits/54e699dd67e244de3c6bb02b8b2e6b6305255606
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bigpemu/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/bi/bigpemu/package.nix b/pkgs/by-name/bi/bigpemu/package.nix
index 57fadfd0ffb5..580328557216 100644
--- a/pkgs/by-name/bi/bigpemu/package.nix
+++ b/pkgs/by-name/bi/bigpemu/package.nix
@@ -11,12 +11,12 @@
 let
   bigpemu-unwrapped = stdenv.mkDerivation rec {
     pname = "BigPEmu";
-    version = "1.17";
+    version = "1.18";
     src = fetchurl {
       url = "https://www.richwhitehouse.com/jaguar/builds/BigPEmu_Linux64_v${
         builtins.replaceStrings [ "." ] [ "" ] version
       }.tar.gz";
-      hash = "sha256-R5f3LD5RcGwdwcZqXGaCSFDyHaJrQ1ghS3kqVvBd38A=";
+      hash = "sha256-fYzC1gYi6/6/Ouxd1reRXRGHshLwLFK4N/Md7GiiU9Y=";
     };
 
     installPhase = ''
@@ -24,16 +24,6 @@ let
       tar -xvf $src -C $out/bin --strip-components=1
     '';
 
-    meta = {
-      description = "Atari Jaguar Emulator (BigPEmu) by Richard Whitehouse";
-      homepage = "https://www.richwhitehouse.com/jaguar/index.php";
-      license = lib.licenses.unfree;
-      maintainers = with lib.maintainers; [
-        tombert
-        hughobrien
-      ];
-      platforms = with lib.platforms; [ "x86_64-linux" ];
-    };
   };
 in
 buildFHSEnv {
@@ -45,6 +35,16 @@ buildFHSEnv {
     libGLU
     SDL2
   ];
+  meta = {
+    description = "Atari Jaguar Emulator (BigPEmu) by Richard Whitehouse";
+    homepage = "https://www.richwhitehouse.com/jaguar/index.php";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      tombert
+      hughobrien
+    ];
+    platforms = with lib.platforms; [ "x86_64-linux" ];
+  };
   runScript = "${bigpemu-unwrapped}/bin/bigpemu";
   passthru = {
     unwrapped = bigpemu-unwrapped;
