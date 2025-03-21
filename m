From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libselinux: fix build on 32-bit LFS platforms
Date: Fri, 21 Mar 2025 04:43:05 +0000
Message-ID: <391728.rc2006839294@nixpkgs.nixlore.dev>
In-Reply-To: <391728.rc2006823959@nixpkgs.nixlore.dev>
References: <391728@nixpkgs.nixlore.dev> <391728.rc2006823959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391728#discussion_r2006839294
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
> @@ -57,6 +57,17 @@ stdenv.mkDerivation (
> [...]
> +        url = "https://github.com/SELinuxProject/selinux/commit/86211534862622124d26e8570034efc1f5d78823.patch";
> +        hash = "sha256-ndPOZWPyO/o8R2ay9H1q7OIOh4diAoZK45PF+mFdvbY=";
> +        postFetch = ''
> +          mv "$out" $TMPDIR/patch
> +          ${buildPackages.patchutils_0_3_3}/bin/filterdiff \
> +              -i 'a/libselinux/*' --strip 1 <$TMPDIR/patch >"$out"
> +        '';
> +      })

done. please note that the patch isn't the latest iteration of the PR; I raised an issue when building with `USE_LFS=n`, but since we do not build nor allow building with `USE_LFS=n` we are good with the simpler version (and this is what I tested / vendored)
