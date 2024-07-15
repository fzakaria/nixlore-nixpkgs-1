From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spotifyd: 0.3.5-unstable-2024-02-18 -> 0.3.5-unstable-2024-07-10; enable `withKeyring` by default; refactor
Date: Mon, 15 Jul 2024 16:50:27 +0000
Message-ID: <326670.rc1678132400@nixpkgs.nixlore.dev>
In-Reply-To: <326670.rc1677289307@nixpkgs.nixlore.dev>
References: <326670@nixpkgs.nixlore.dev> <326670.rc1677289307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326670#discussion_r1678132400
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotifyd/package.nix b/pkgs/by-name/sp/spotifyd/package.nix
> @@ -15,7 +15,7 @@
>    withPortAudio ? stdenv.isDarwin,
>    portaudio,
>    withMpris ? stdenv.isLinux,
> -  withKeyring ? false,
> +  withKeyring ? true,

The keyring and it's [backend](https://github.com/hwchen/keyring-rs) are cross platform -- you can see them building with this in CI for MacOS [here](https://github.com/Spotifyd/spotifyd/blob/8fb0b9a5cce46d2e99e127881a04fb1986e58008/.github/workflows/ci.yml#L61-L62)

This did make me realize `dbus` will only need to be used on Linux, though :)
