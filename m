From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 12 Feb 2024 08:23:54 +0000
Message-ID: <284507.rc1485852788@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1485693835@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1485693835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1485852788
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -96,6 +96,11 @@ let
>      ln -s ${lib.escapeShellArg newuidmapPath} "$out/bin/newuidmap"
>      ln -s ${lib.escapeShellArg newgidmapPath} "$out/bin/newgidmap"
>    '');
> +  # Singularity implements CDI support since 4.0.0
> +  # (https://github.com/sylabs/singularity/releases/tag/v4.0.0-rc.1). Before
> +  # this version, we need to use the runtime wrapper to enable GPU
> +  # support.
> +  supports-cdi = lib.versionAtLeast version "4";

Not familiar with Apptainer/Singularity, as far as I have checked, Apptainer does not support CDI, right?
