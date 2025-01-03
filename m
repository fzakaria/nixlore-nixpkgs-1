From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Fri, 03 Jan 2025 12:27:02 +0000
Message-ID: <369956.rc1901740020@nixpkgs.nixlore.dev>
In-Reply-To: <369956.rc1900432775@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev> <369956.rc1900432775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#discussion_r1901740020
X-GitHub-Login: markuskowa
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

There is also `--replace-quiet` which should do the job.
