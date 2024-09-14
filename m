From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: Add wrapGAppsHook3
Date: Sat, 14 Sep 2024 01:35:48 +0000
Message-ID: <341222.rc1759637542@nixpkgs.nixlore.dev>
In-Reply-To: <341222.rc1756010171@nixpkgs.nixlore.dev>
References: <341222@nixpkgs.nixlore.dev> <341222.rc1756010171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341222#discussion_r1759637542
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -95,7 +96,14 @@ in stdenv'.mkDerivation (finalAttrs: {
> [...]
> +  preFixup = ''
> +    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  dontWrapGApps = true;
> +
>    nativeBuildInputs = [
> +    wrapGAppsHook

The difference between `wrapGAppsHook3` and `wrapGAppsNoGuiHook` is just the former propagates `gtk3` and `librsvg`, which should not be needed as you just want some environment variables to find schemas. See https://github.com/NixOS/nixpkgs/blob/36316edca39a1f1575613d5ca71bffade3e8a814/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix#L20-L38
