From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] figma-linux: add NIXOS_OZONE_WL workaround
Date: Sun, 19 May 2024 06:52:57 +0000
Message-ID: <309406.rc1605961214@nixpkgs.nixlore.dev>
In-Reply-To: <309406.patch.fb609d558bdc@nixpkgs.nixlore.dev>
References: <309406@nixpkgs.nixlore.dev> <309406.patch.fb609d558bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309406#discussion_r1605961214
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/figma-linux/default.nix b/pkgs/applications/graphics/figma-linux/default.nix
> @@ -17,7 +18,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> -  nativeBuildInputs = [ autoPatchelfHook dpkg wrapGAppsHook3 ];
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    dpkg
> +    makeWrapper
> +    wrapGAppsHook3

By adding `wrapGAppsHook3` and manually `wrapProgram`, you are wrapping `figma-linux` two times. See https://github.com/NixOS/nixpkgs/blob/nixos-unstable/doc/languages-frameworks/gnome.section.md#when-using-wrapgapps-hook-with-special-derivers-you-can-end-up-with-double-wrapped-binaries-ssec-gnome-common-issues-double-wrapped
