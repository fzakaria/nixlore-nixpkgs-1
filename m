From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Wed, 01 Jan 2025 20:28:41 +0000
Message-ID: <369956.rc1900456772@nixpkgs.nixlore.dev>
In-Reply-To: <369956.rc1900432775@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev> <369956.rc1900432775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#discussion_r1900456772
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/ucc/package.nix b/pkgs/by-name/uc/ucc/package.nix
> @@ -33,43 +56,55 @@ stdenv.mkDerivation rec {
> [...]
> -        --replace "/bin/bash" "${stdenv.shell}"
> +      if ! grep -q "/bin/bash" "$comp"; then
> +        continue
> +      fi
> +      substituteInPlace "$comp" \
> +        --replace-fail \
> +          "/bin/bash" \
> +          "${effectiveStdenv.shell}"

The intent of the code is to replace occurrences of `/bin/bash`; issuing a warning when the substitution fails (because some of the files don’t contain `/bin/bash`) doesn’t make sense (there’s nothing to warn about because there’s nothing to fix). Instead, we should only patch files which do contain `/bin/bash` and fail when we are unable to.

I can rewrite the expression with `grep` instead of `find` to make that more clear if that would help!
