From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify_player: Install shell completions
Date: Wed, 04 Jun 2025 04:02:11 +0000
Message-ID: <411258.rc2125568295@nixpkgs.nixlore.dev>
In-Reply-To: <411258.patch.c7ef20e66c55@nixpkgs.nixlore.dev>
References: <411258@nixpkgs.nixlore.dev> <411258.patch.c7ef20e66c55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411258#discussion_r2125568295
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify-player/package.nix b/pkgs/by-name/sp/spotify-player/package.nix
> @@ -105,16 +111,21 @@ rustPlatform.buildRustPackage rec {
> [...]
> -      --prefix DYLD_LIBRARY_PATH : "${lib.makeLibraryPath [ libsixel ]}"
> -  '';
> +  postInstall =
> +    let
> +      inherit (lib.strings) optionalString;
> +    in
> +    # sixel-sys is dynamically linked to libsixel
> +    optionalString (stdenv.hostPlatform.isDarwin && withSixel) ''

```suggestion
    lib.optionalString (stdenv.hostPlatform.isDarwin && withSixel) ''
```
