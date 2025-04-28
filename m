From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyperhdr: unvendoring
Date: Mon, 28 Apr 2025 20:42:56 +0000
Message-ID: <399079.rc2064588322@nixpkgs.nixlore.dev>
In-Reply-To: <399079.patch.650017cd9824@nixpkgs.nixlore.dev>
References: <399079@nixpkgs.nixlore.dev> <399079.patch.650017cd9824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399079#discussion_r2064588322
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
> @@ -38,11 +45,30 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://github.com/awawa-dev/HyperHDR/pull/1161.patch";
> +      hash = "sha256-a50RNbbhi40vigGLn1IBy7m5FKET6bbPNhLsoLE+ReI=";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace sources/sound-capture/linux/SoundCaptureLinux.cpp \
> +      --replace "libasound.so.2" "${alsa-lib}/lib/libasound.so.2"

```suggestion
      --replace "libasound.so.2" "${lib.getLib alsa-lib}/lib/libasound.so.2"
```

This will pick a `lib` output, if it exists and makes this more robust against further migrations of the alsa-lib package.
