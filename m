From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Tue, 28 Nov 2023 08:48:34 +0000
Message-ID: <269551.rc1407413213@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1406770078@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1406770078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1407413213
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

Better?
