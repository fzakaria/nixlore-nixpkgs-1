From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docopts: install shell helper script
Date: Tue, 10 Feb 2026 16:08:31 +0000
Message-ID: <379864.rc2788882671@nixpkgs.nixlore.dev>
In-Reply-To: <379864.patch.7247c01979b6@nixpkgs.nixlore.dev>
References: <379864@nixpkgs.nixlore.dev> <379864.patch.7247c01979b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379864#discussion_r2788882671
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docopts/package.nix b/pkgs/by-name/do/docopts/package.nix
> @@ -25,6 +25,10 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-+pMgaHB69itbQ+BDM7/oaJg3HrT1UN+joJL7BO/2vxE=";
>  
> +  postInstall = ''
> +    install -D -m 755 ./docopts.sh $out/bin/docopts.sh

docopts.sh is meant to be sourced in another script, why do you install it in `$out/bin` with executable permissions? If it is in a directory that is in `PATH`, to my knowledge, `source docopt.sh` should work just fine without being executable. I'm also not sure what the conventions around shell libraries are in nix packages, it might be that they don't go in `bin`.
