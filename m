From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix Darwin build on staging-next
Date: Wed, 26 Jun 2024 17:26:17 +0000
Message-ID: <322388.rc1655269157@nixpkgs.nixlore.dev>
In-Reply-To: <322388.rc1654701774@nixpkgs.nixlore.dev>
References: <322388@nixpkgs.nixlore.dev> <322388.rc1654701774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322388#discussion_r1655269157
X-GitHub-Login: reckenrode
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

It’s to avoid creating dead symlinks because not everything is in the bootstrap tools tarball.
