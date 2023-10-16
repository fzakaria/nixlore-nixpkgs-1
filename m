From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: delete unused paths in source tarball
Date: Mon, 16 Oct 2023 06:46:09 +0000
Message-ID: <261285.rc1360186303@nixpkgs.nixlore.dev>
In-Reply-To: <261285.patch.97738d7a1715@nixpkgs.nixlore.dev>
References: <261285@nixpkgs.nixlore.dev> <261285.patch.97738d7a1715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261285#discussion_r1360186303
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -152,9 +153,30 @@ let
> [...]
> +
> +        echo moving remains out of \$out
> +        mv $out source
> +
> +        echo recompressing final contents into new tarball
> +        # try to make a deterministic tarball
> +        tar \
> +          --use-compress-program "zstd -T0" \

Please don't use blind auto-detection of cores.  Here I'd suggest simply `-T$NIX_BUILD_CORES`

You know, the issue is when you have many-core machine.  For example, on Hydra we have 80-core machines with --max-jobs 40, so 40*80 is quite a lot.
