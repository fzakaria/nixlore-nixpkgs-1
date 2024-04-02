From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3.pkgs.waitress-django/cudaPackages.saxpy/doc/test-runner: Use lib.fileset
Date: Tue, 02 Apr 2024 15:45:34 +0000
Message-ID: <300428.rc1548137370@nixpkgs.nixlore.dev>
In-Reply-To: <300428.rc1546223493@nixpkgs.nixlore.dev>
References: <300428@nixpkgs.nixlore.dev> <300428.rc1546223493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300428#discussion_r1548137370
X-GitHub-Login: infinisil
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

As mentioned earlier, I'd really recommend explicitly selecting the files to include:

```suggestion
    fileset = pkgs.lib.fileset.unions [ ... ];
```

That's going to be much more resilient.
