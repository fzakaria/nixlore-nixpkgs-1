From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 21.09.20 -> 23.11.29
Date: Wed, 29 Nov 2023 17:22:09 +0000
Message-ID: <269444.rc1409634703@nixpkgs.nixlore.dev>
In-Reply-To: <269444.rc1408512270@nixpkgs.nixlore.dev>
References: <269444@nixpkgs.nixlore.dev> <269444.rc1408512270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269444#discussion_r1409634703
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
> @@ -62,18 +57,18 @@ mkDerivation rec {
> [...]
> +  patches = [
> +    # remove when updating to 23.11
> +    ./dont-shadow-final-properties.patch
> +  ];
> +
>    qtWrapperArgs = [
>      "--prefix FREI0R_PATH : ${frei0r}/lib/frei0r-1"
>      "--prefix LADSPA_PATH : ${ladspaPlugins}/lib/ladspa"

It was apparently broken by 5f702e92207a43e189a180950f6dc6f8c4d22cfd.
`jackrack/filter_ladspa.yml` is just missing from mlt.

The LADSPA filters reappear and work if mlt is overridden with
`shotcut = qt6Packages.callPackage ../applications/video/shotcut { mlt = mlt.override { enableQt = true; }; };`
but this pulls Qt5 back in, which is not what we want, I guess.
So the fix should be done in mlt package, replacing qt5 with qt6 there and enabling it for shotcut.
