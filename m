From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Wed, 01 Jan 2025 17:05:22 +0000
Message-ID: <369956.rc1900432775@nixpkgs.nixlore.dev>
In-Reply-To: <369956.patch.7844184e59cc@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev> <369956.patch.7844184e59cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#discussion_r1900432775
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

Doesn't this just add more code? If "/bin/bash" does not exists in the script skip it and then we run `substituteInPlace` with ` --replace-fail` (which should never fail at this point). 
 Why not use `substituteInPlace` with `--replace-warn` and remove the `if ! grep /bin/bash` part?
