From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.1.2
Date: Sat, 22 Mar 2025 14:41:46 +0000
Message-ID: <391823.rc2008787760@nixpkgs.nixlore.dev>
In-Reply-To: <391823.rc2008327811@nixpkgs.nixlore.dev>
References: <391823@nixpkgs.nixlore.dev> <391823.rc2008327811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391823#discussion_r2008787760
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  meta = {
> +    description = "Blazing-fast system monitoring for your desktop";
> +    homepage = "https://github.com/Abdenasser/neohtop";
> +    changelog = "https://github.com/Abdenasser/neohtop/releases/tag/${src.tag}";
> +    mainProgram = "NeoHtop";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

If you like you could try using the following patch:

```diff
diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
index 592336407a73..4a4499c52e31 100644
--- a/pkgs/by-name/ne/neohtop/package.nix
+++ b/pkgs/by-name/ne/neohtop/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   cargo-tauri,
   nodejs,
@@ -10,8 +11,6 @@
   fetchFromGitHub,
   glib,
   gtk3,
-  libsoup_2_4,
-  openssl,
   nix-update-script,
 }:
 
@@ -46,11 +45,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nodejs
   ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     glib
     gtk3
-    openssl
-    libsoup_2_4
     webkitgtk_4_1
   ];
 
@@ -62,7 +59,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/Abdenasser/neohtop/releases/tag/v${finalAttrs.version}";
     mainProgram = "NeoHtop";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ emaryn ];
   };
 })
```

Tested on both `x86_64-linux` and `x86_64-darwin`, seems to work fine. However if you really don't want to support darwin, that of course is totally fine as well, just mark this conversation as resolved.

In any case, even on linux the `openssl` and `libsoup_2_4` dependencies don't seem to be needed, if I'm not mistaken.
