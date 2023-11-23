From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable multithreading for `xz` decompression
Date: Thu, 23 Nov 2023 17:46:25 +0000
Message-ID: <263446.rc1403636751@nixpkgs.nixlore.dev>
In-Reply-To: <263446.patch.80627bfe8ff3@nixpkgs.nixlore.dev>
References: <263446@nixpkgs.nixlore.dev> <263446.patch.80627bfe8ff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263446#discussion_r1403636751
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1057,7 +1057,11 @@ _defaultUnpack() {
> [...]
>              *.tar.xz | *.tar.lzma | *.txz)
>                  # Don't rely on tar knowing about .xz.
> -                xz -d < "$fn" | tar xf - --warning=no-timestamp
> +                # Additionally, we have multiple different xz binaries with different feature sets in different
> +                # stages. The XZ_OPT env var is only used by the full "XZ utils" implementation, which supports
> +                # the --threads (-T) flag. This allows us to enable multithreaded decompression exclusively on
> +                # that implementation, without the use of complex bash conditionals and checks.
> +                XZ_OPT="--threads=$NIX_BUILD_CORES" xz -d < "$fn" | tar xf - --warning=no-timestamp

Should this be dependent upon `enableParallelBuilding` (or maybe a new `enableParallelUnpacking`) being enabled, like in `buildPhase()`?

https://github.com/NixOS/nixpkgs/blob/570757826e62bcc814068e233e71eeb2f4294f50/pkgs/stdenv/generic/setup.sh#L1289-L1293
