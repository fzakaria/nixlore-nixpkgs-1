From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vesktop: 0.3.3 -> 0.4.1
Date: Sun, 22 Oct 2023 20:00:00 +0000
Message-ID: <262652.rc1367961683@nixpkgs.nixlore.dev>
In-Reply-To: <262652.rc1367878188@nixpkgs.nixlore.dev>
References: <262652@nixpkgs.nixlore.dev> <262652.rc1367878188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262652#discussion_r1367961683
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -92,7 +94,12 @@ stdenv.mkDerivation rec {
> [...]
>      let
> -      libPath = lib.makeLibraryPath [ pipewire ];
> +      # this is mainly required for venmic
> +      libPath = lib.makeLibraryPath [
> +        libpulseaudio
> +        pipewire
> +        gcc13Stdenv.cc.cc.lib
> +      ];

i think a future pr would be a good idea. i'll change the platforms and broken status for this pr until we can get everything resolved
