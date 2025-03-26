From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kitty reproducibility fix
Date: Wed, 26 Mar 2025 15:18:03 +0000
Message-ID: <393392.rc2014413849@nixpkgs.nixlore.dev>
In-Reply-To: <393392.patch.99f5c0a5853b@nixpkgs.nixlore.dev>
References: <393392@nixpkgs.nixlore.dev> <393392.patch.99f5c0a5853b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393392#discussion_r2014413849
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
> @@ -287,7 +294,7 @@ buildPythonApplication rec {
> 
>      installShellCompletion --cmd kitty \
>        --bash <("$out/bin/kitty" +complete setup bash) \
> -      --fish <("$out/bin/kitty" +complete setup fish2) \
> +      --fish <("$out/bin/kitty" +complete setup fish2 | LC_ALL=C sort) \

Indeed, one of the issues has to do with the generation of fish completions, but you can't just sort a shell script. This breaks the `fish` completion for `kitty`.
