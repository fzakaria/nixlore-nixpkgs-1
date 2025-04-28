From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyperhdr: unvendoring
Date: Mon, 28 Apr 2025 21:07:18 +0000
Message-ID: <399079.rc2064739854@nixpkgs.nixlore.dev>
In-Reply-To: <399079.patch.650017cd9824@nixpkgs.nixlore.dev>
References: <399079@nixpkgs.nixlore.dev> <399079.patch.650017cd9824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399079#discussion_r2064739854
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
> @@ -38,23 +45,44 @@ stdenv.mkDerivation rec {
> [...]
> +    # Allow completly unvendoring hyperhdr
> +    # This can be removed on the next hyperhdr release
> +    ./unvendor.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace sources/sound-capture/linux/SoundCaptureLinux.cpp \
> +      --replace "libasound.so.2" "${lib.getLib alsa-lib}/lib/libasound.so.2"

> substituteStream() in derivation hyperhdr-21.0.0.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'sources/sound-capture/linux/SoundCaptureLinux.cpp')

I think we want it to fail.
