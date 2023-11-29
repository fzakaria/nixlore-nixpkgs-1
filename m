From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 21.09.20 -> 23.11.29
Date: Wed, 29 Nov 2023 16:25:22 +0000
Message-ID: <269444.rc1409553538@nixpkgs.nixlore.dev>
In-Reply-To: <269444.rc1408512270@nixpkgs.nixlore.dev>
References: <269444@nixpkgs.nixlore.dev> <269444.rc1408512270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269444#discussion_r1409553538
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

I think the reason is `melt` not recognizing the filters: they do not show up in `melt -query filters`, and there should be for example `melt -query filter=ladspa.1890`, which is not. I'm trying to compare with older versions where it  worked (using containers because of glibc/libmltjackrack/libjack runtime linking insanities preventing ladspa `.so` plugins being loaded).
