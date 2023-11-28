From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 21.09.20 -> 23.11.29
Date: Tue, 28 Nov 2023 22:52:01 +0000
Message-ID: <269444.rc1408512270@nixpkgs.nixlore.dev>
In-Reply-To: <269444.patch.66f8bb337ade@nixpkgs.nixlore.dev>
References: <269444@nixpkgs.nixlore.dev> <269444.patch.66f8bb337ade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269444#discussion_r1408512270
X-GitHub-Login: eclairevoyant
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

Was this actually tested? all of the previous PRs have the missing plugin regression mentioned in https://github.com/NixOS/nixpkgs/pull/201905#discussion_r1320980705 which doesn't seem to have been addressed here.
