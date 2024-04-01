From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3.pkgs.waitress-django/cudaPackages.saxpy/doc/test-runner: Use lib.fileset
Date: Mon, 01 Apr 2024 11:12:59 +0000
Message-ID: <300428.rc1546223493@nixpkgs.nixlore.dev>
In-Reply-To: <300428.patch.c4f0a5aaa19a@nixpkgs.nixlore.dev>
References: <300428@nixpkgs.nixlore.dev> <300428.patch.c4f0a5aaa19a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300428#discussion_r1546223493
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -99,7 +99,10 @@ in pkgs.stdenv.mkDerivation {
>      nixos-render-docs
>    ];
>  
> -  src = ./.;
> +  src = pkgs.lib.fileset.toSource {
> +    root = ./.;
> +    fileset = pkgs.lib.fileset.difference ./. (pkgs.lib.fileset.unions [ ./common.nix ./default.nix ./shell.nix ]);

Side notes:

- I frequently find myself repeating some kind of a [`fileFilter`](https://github.com/SomeoneSerge/dust3r.nix/blob/2c5ed64144bc95ef504de21083a13c03092c40fb/package.nix#L37) to discard the nix files. Makes me wonder if we want a shorthand for this...
- Can unnest e.g. via [`lib.pipe`](https://github.com/SomeoneSerge/dust3r.nix/blob/2c5ed64144bc95ef504de21083a13c03092c40fb/package.nix#L35)
