From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-grub: init at 1.0.0
Date: Mon, 03 Jun 2024 18:07:44 +0000
Message-ID: <316752.rc1624862460@nixpkgs.nixlore.dev>
In-Reply-To: <316752.patch.524cca3578e5@nixpkgs.nixlore.dev>
References: <316752@nixpkgs.nixlore.dev> <316752.patch.524cca3578e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316752#discussion_r1624862460
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-grub/package.nix b/pkgs/by-name/ca/catppuccin-grub/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  flavor ? "mocha", # override with your chosen flavor
> +}:
> +let
> +  version = "1.0.0";
> +in
> +stdenvNoCC.mkDerivation rec {

Here, instead of of using `let` `in` to specify version, you could specify it inside the derivation, and then reference it using the `finalAttrs:` pattern, which is a way to access other attributes of a derivation without the `rec` keyword.

This is not required, but I'd recommend it

```diff
-let
-  version = "1.0.0";
-in
-stdenvNoCC.mkDerivation rec {
+
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "catppuccin-grub";
-  inherit version;
+  version = "1.0.0";

   src = fetchFromGitHub {
     owner = "catppuccin";
     repo = "grub";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-/bSolCta8GCZ4lP0u5NVqYQ9Y3ZooYCNdTwORNvR7M0=";
   };

@@ -34,4 +32,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = with lib.maintainers; [isabelroses mimvoid];
     platforms = lib.platforms.linux;
   };
-}
+})
```
