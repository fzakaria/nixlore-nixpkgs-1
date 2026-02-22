From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpkgconf: 2.4.3 -> 2.5.1
Date: Sun, 22 Feb 2026 13:30:52 +0000
Message-ID: <424958.rc2837844624@nixpkgs.nixlore.dev>
In-Reply-To: <424958.rc2831388309@nixpkgs.nixlore.dev>
References: <424958@nixpkgs.nixlore.dev> <424958.rc2831388309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424958#discussion_r2837844624
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpkgconf/package.nix b/pkgs/by-name/li/libpkgconf/package.nix
> @@ -23,7 +26,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  nativeBuildInputs = [
> +    automake
> +    autoconf
> +    libtool
> +    removeReferencesTo
> +  ];
> +
> +  preConfigure = "./autogen.sh";

I believe they mean this:
```diff
diff --git a/pkgs/by-name/li/libpkgconf/package.nix b/pkgs/by-name/li/libpkgconf/package.nix
index c10c6eb3f447..0279b301f7c4 100644
--- a/pkgs/by-name/li/libpkgconf/package.nix
+++ b/pkgs/by-name/li/libpkgconf/package.nix
@@ -7,6 +7,7 @@
   libtool,
   removeReferencesTo,
   gitUpdater,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,10 +32,9 @@ stdenv.mkDerivation (finalAttrs: {
     autoconf
     libtool
     removeReferencesTo
+    autoreconfHook
   ];
 
-  preConfigure = "./autogen.sh";
-
   enableParallelBuilding = true;
 
   # Debian has outputs like these too
```
