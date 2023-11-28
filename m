From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable multithreading for `xz` decompression
Date: Tue, 28 Nov 2023 22:01:51 +0000
Message-ID: <263446.rc1408473775@nixpkgs.nixlore.dev>
In-Reply-To: <263446.rc1403636751@nixpkgs.nixlore.dev>
References: <263446@nixpkgs.nixlore.dev> <263446.rc1403636751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263446#discussion_r1408473775
X-GitHub-Login: emilylange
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

As far as I am aware, `enableParallelBuilding` serves a different purpose.

E.g. certain `Makefile`s won't work with `-j${NIX_BUILD_CORES}`, which is why it is still not enabled by default (though there have been attempts at changing the default for `mkDerivation` in the past).
See #142338 and https://discourse.nixos.org/t/rfc-make-stdenv-to-build-in-parallel-by-default/15684.

`xz`, on the other hand, produces the same `tar` output both in multi-threaded and single-threaded mode. So there shouldn't be a single breakage due to this change.
