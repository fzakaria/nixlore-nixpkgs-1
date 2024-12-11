From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: reduce closure size
Date: Wed, 11 Dec 2024 18:22:08 +0000
Message-ID: <364275.rc1880699160@nixpkgs.nixlore.dev>
In-Reply-To: <364275.rc1880692306@nixpkgs.nixlore.dev>
References: <364275@nixpkgs.nixlore.dev> <364275.rc1880692306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364275#discussion_r1880699160
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -49,6 +49,20 @@ buildNpmPackage rec {
>  
>    npmFlags = [ "--legacy-peer-deps" ];
>  
> +  postConfigure = ''
> +    # we want to build everything from source
> +    rm -r node_modules/argon2/prebuilds
> +    rm -r node_modules/bufferutil/prebuilds
> +    rm -r node_modules/{@microsoft/signalr/node_modules/,}utf-8-validate/prebuilds

Good idea. The only disadvantage is that it doesn't break if one of these moves to a different build system.
