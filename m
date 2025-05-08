From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Thu, 08 May 2025 10:49:52 +0000
Message-ID: <396595.rc2079478578@nixpkgs.nixlore.dev>
In-Reply-To: <396595.rc2079456041@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev> <396595.rc2079456041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#discussion_r2079478578
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -123,7 +123,9 @@ let
>    #   allowUnfree = false;
>    #   allowUnfreePredicate = (x: pkgs.lib.hasPrefix "vscode" x.name);
>    # }
> -  allowUnfreePredicate = config.allowUnfreePredicate or (x: false);
> +  allowUnfreePredicate =
> +    config.allowUnfreePredicate
> +      or (pkg: builtins.elem (lib.getName pkg) config.allowUnfreePackages or [ ]);

My current thinking is, that it is a nice feature that I can define my own `allowUnfreePredicate` that ignores or uses `config.allowUnfreePackages` however I see fit.

It would also be possible that a self defined predicate is automatically merged with the packages defined in `config.allowUnfreePackages` - but I do not know if that would be the nix way, given that it basically prevents me from temporarily overriding `config.allowUnfreePackages` by setting my own `allowUnfreePredicate`. I would definitely like some input from experienced nixpkgs developers on this.
