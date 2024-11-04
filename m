From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprsome: init at 0.1.12
Date: Mon, 04 Nov 2024 12:35:19 +0000
Message-ID: <352677.rc1827663056@nixpkgs.nixlore.dev>
In-Reply-To: <352677.patch.e101d57e4448@nixpkgs.nixlore.dev>
References: <352677@nixpkgs.nixlore.dev> <352677.patch.e101d57e4448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352677#discussion_r1827663056
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprsome/package.nix b/pkgs/by-name/hy/hyprsome/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = {
> +    description = "Awesome-like workspaces for Hyprland";
> +    homepage = "https://github.com/sopa0/hyprsome";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ bhasherbel ];
> +    platforms = lib.platforms.linux;
> +    mainProgram = "hyprsome";
> +    versionCheckProgramArg = "--version";

```suggestion
```
`versionCheckProgramArg` is not a `meta` attribute, see https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook

But I realized the version suffix `-unstable-2024-05-20` doesn't work so well with `versionCheckHook` atm and one would have to use [`testers.testVersion`](https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion).

If you are curious but no need to add:
```patch
diff --git a/pkgs/by-name/hy/hyprsome/package.nix b/pkgs/by-name/hy/hyprsome/package.nix
index de7d5e2ebb30..1b13219b0deb 100644
--- a/pkgs/by-name/hy/hyprsome/package.nix
+++ b/pkgs/by-name/hy/hyprsome/package.nix
@@ -2,11 +2,15 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  testers,
+  hyprsome,
 }:
-
+let
+  version = "0.1.12-unstable-2024-05-20";
+in
 rustPlatform.buildRustPackage {
   pname = "hyprsome";
-  version = "0.1.12-unstable-2024-05-20";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "sopa0";
@@ -17,6 +21,11 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-Jqx77/PDWEJ+NPJN2R6n4w9nVPXQoHeuVfYKUB3i9Lg=";
 
+  passthru.tests.version = testers.testVersion {
+    package = hyprsome;
+    version = builtins.head (lib.strings.splitString "-unstable-" version);
+  };
+
   meta = {
     description = "Awesome-like workspaces for Hyprland";
     homepage = "https://github.com/sopa0/hyprsome";
@@ -24,6 +33,5 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [ bhasherbel ];
     platforms = lib.platforms.linux;
     mainProgram = "hyprsome";
-    versionCheckProgramArg = "--version";
   };
 }
```
Also the other solution using the earlier commit of the version bump to `0.1.12` instead would require other changes:
```
ERROR: The Cargo.lock contains git dependencies

This is currently not supported in the fixed-output derivation fetcher.
Use cargoLock.lockFile / importCargoLock instead.
```
So maybe just leave the version check out or add it with a later version update ;)
