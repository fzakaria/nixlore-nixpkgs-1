From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libselinux: fix build on 32-bit LFS platforms
Date: Fri, 21 Mar 2025 04:20:26 +0000
Message-ID: <391728.rc2006823959@nixpkgs.nixlore.dev>
In-Reply-To: <391728.patch.3bf802162e2a@nixpkgs.nixlore.dev>
References: <391728@nixpkgs.nixlore.dev> <391728.patch.3bf802162e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391728#discussion_r2006823959
X-GitHub-Login: RossComputerGuy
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

> This commit does not belong to any branch on this repository, and may belong to a fork outside of the repository.

Is this from a PR? If so, let's vendor the patch and reference the PR
