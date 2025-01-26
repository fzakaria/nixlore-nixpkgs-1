From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hauk: init at 1.7.0
Date: Sun, 26 Jan 2025 22:12:57 +0000
Message-ID: <377050.c2614611641@nixpkgs.nixlore.dev>
In-Reply-To: <377050@nixpkgs.nixlore.dev>
References: <377050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377050#issuecomment-2614611641
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recommendations:
```patch
diff --git a/pkgs/by-name/ha/hauk/package.nix b/pkgs/by-name/ha/hauk/package.nix
index 3d1edeb9bdf9..61a305586a0c 100644
--- a/pkgs/by-name/ha/hauk/package.nix
+++ b/pkgs/by-name/ha/hauk/package.nix
@@ -1,29 +1,37 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
 }:
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "hauk";
   version = "1.6.2";
 
   src = fetchFromGitHub {
     owner = "bilde2910";
     repo = "Hauk";
-    rev = "v1.6.2";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-h5OXAFkaQ1nmeF6AjFQ81JCD8mZCIZAPz0JEK9cwghI=";
   };
 
+  dontConfigure = true;
+  dontBuild = true;
+
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/
     cp -R ./backend-php/* $out/
     cp -R ./frontend/* $out/
+
+    runHook postInstall
   '';
 
   meta = {
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ hlad ];
     description = "Hauk is a fully open source, self-hosted location sharing service.";
     homepage = "https://github.com/bilde2910/Hauk";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hlad ];
+    platforms = lib.platforms.unix;
   };
-}
+})
```
