From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix Darwin build on staging-next
Date: Wed, 26 Jun 2024 12:18:01 +0000
Message-ID: <322388.rc1654701774@nixpkgs.nixlore.dev>
In-Reply-To: <322388.patch.c6e9b98725ab@nixpkgs.nixlore.dev>
References: <322388@nixpkgs.nixlore.dev> <322388.patch.c6e9b98725ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322388#discussion_r1654701774
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -266,10 +265,98 @@ in
> [...]
> +              strip
> +              vtool
> +            )
> +
> +            mkdir -p "$out/bin"
> +            for tool in "''${cctools[@]}"; do
> +              toolsrc="${bootstrapTools}/bin/$tool"
> +              if [ -e "$toolsrc" ]; then

What's the motivation behind the scalpel-like precision here? Do we need to exclude gas or llvm-* for some reason?
