From: "adamjhf" <git@freeth.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] wrap program for dynamically linked libraries
Date: Sat, 15 Feb 2025 22:41:47 +0000
Message-ID: <382426.patch.57d4ad52cc6c@nixpkgs.nixlore.dev>
In-Reply-To: <382426@nixpkgs.nixlore.dev>
References: <382426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382426/commits/57d4ad52cc6cf26d820b11456619c3efe2699b19
X-GitHub-Login: adamjhf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailwindcss_4/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tailwindcss_4/package.nix b/pkgs/by-name/ta/tailwindcss_4/package.nix
index 9dfc8a3967b7..ba95c12a9576 100644
--- a/pkgs/by-name/ta/tailwindcss_4/package.nix
+++ b/pkgs/by-name/ta/tailwindcss_4/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchurl,
   runCommand,
+  autoPatchelfHook,
+  makeWrapper,
   tailwindcss_4,
 }:
 let
@@ -38,13 +40,23 @@ stdenv.mkDerivation {
     inherit hash;
   };
 
+  nativeBuildInputs = lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
+  buildInputs = [ makeWrapper ];
+
   dontUnpack = true;
-  dontConfigure = true;
   dontBuild = true;
-  dontFixup = true;
+  dontStrip = true;
 
   installPhase = ''
-    install -D $src $out/bin/tailwindcss
+    mkdir -p $out/bin
+    install -m755 $src $out/bin/tailwindcss
+  '';
+
+  # libstdc++.so.6 for @parcel/watcher
+  postFixup = ''
+    wrapProgram $out/bin/tailwindcss --prefix LD_LIBRARY_PATH : ${
+      lib.makeLibraryPath [ stdenv.cc.cc.lib ]
+    }
   '';
 
   passthru.tests.helptext = runCommand "tailwindcss-test-helptext" { } ''
