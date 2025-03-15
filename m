From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Sat, 15 Mar 2025 13:39:15 +0000
Message-ID: <303690.rc1996864645@nixpkgs.nixlore.dev>
In-Reply-To: <303690.rc1996309806@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev> <303690.rc1996309806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r1996864645
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doom64ex-plus/package.nix b/pkgs/by-name/do/doom64ex-plus/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      categories = [ "Game" ];
> +    })
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm644 -t $out/share/icons/hicolor/256x256/apps $src/src/engine/doom64ex-plus.png
> +    install -Dm444 -t $out/bin $src/doom64ex-plus.wad $src/doomsnd.sf2

Okay, I didn't know that `*Flags` variables [can't contain spaces](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-makeFlagsArray). We must use the `*FlagsArray` variables in that case. It runs successfully with this patch:

Patch
```diff
diff --git a/pkgs/by-name/do/doom64ex-plus/package.nix b/pkgs/by-name/do/doom64ex-plus/package.nix
index 4271a4552bc9..e316458bcb6d 100644
--- a/pkgs/by-name/do/doom64ex-plus/package.nix
+++ b/pkgs/by-name/do/doom64ex-plus/package.nix
@@ -43,11 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
   ];
 
-
-  buildFlags = [
-    "CFLAGS=-DDOOM_UNIX_INSTALL -DDOOM_UNIX_SYSTEM_DATADIR="$(out)/share/doom64ex-plus""
-  ];
-
   desktopItems = [
     (makeDesktopItem {
       name = "DOOM64EX-Plus";
@@ -70,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   preBuild = ''
     makeFlagsArray+=("CC=$CC")
+    buildFlagsArray+=('CFLAGS=-DDOOM_UNIX_INSTALL -DDOOM_UNIX_SYSTEM_DATADIR=\"$(out)/share/doom64ex-plus\"')
   '';
 
   meta = {
```
