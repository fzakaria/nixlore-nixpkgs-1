From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 21.09.20 -> 23.11.29
Date: Wed, 29 Nov 2023 09:57:45 +0000
Message-ID: <269444.rc1409036874@nixpkgs.nixlore.dev>
In-Reply-To: <269444.rc1408512270@nixpkgs.nixlore.dev>
References: <269444@nixpkgs.nixlore.dev> <269444.rc1408512270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269444#discussion_r1409036874
X-GitHub-Login: uku3lig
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

thanks for pointing this out, I didn't notice it while testing. frei0r video effects all seem to be present, but ladspa audio filters are indeed missing.

i tried switching LADSPA_PATH to `--set` (from `--prefix`) since other video editing software in nixpkgs seems to use that instead, but sadly without results
