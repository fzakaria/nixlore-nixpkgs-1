From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Tue, 28 Nov 2023 08:35:37 +0000
Message-ID: <269551.rc1407398012@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1406770078@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1406770078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1407398012
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldso.nix b/nixos/modules/config/ldso.nix
> @@ -0,0 +1,61 @@
> [...]
> +      (mkIf pkgs.stdenv.isx86_64 (if isNull config.environment.ldso32 then [
> +        "r /${libDir32}/${ldsoBasename32} - - - - -"
> +      ] else [
> +        "d /${libDir32} 0755 root root - -"
> +        "L+ /${libDir32}/${ldsoBasename32} - - - - ${config.environment.ldso32}"
> +      ]))
> +    ];
> +  };

I could use `optionals` instead of `mkMerge` and `mkIf`, I just didn't think to when switching from activation scripts.

I'm not sure what you mean by "a ternary and some optionals", though. Seems like there need to be 2 ternaries. Even if you could technically avoid them by replicating conditions across optionals, that's just not good code imo. I also want the similarity between the main arch and the 32bit code to be obvious, so using a ternary for one and not the other isn't good.
