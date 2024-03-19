From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages/aliases: init
Date: Tue, 19 Mar 2024 20:40:48 +0000
Message-ID: <297218.rc1531081183@nixpkgs.nixlore.dev>
In-Reply-To: <297218.rc1530904254@nixpkgs.nixlore.dev>
References: <297218@nixpkgs.nixlore.dev> <297218.rc1530904254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297218#discussion_r1531081183
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -108,7 +109,9 @@ let
>      })
>      (callPackage ../development/cuda-modules/cuda-samples/extension.nix {inherit cudaVersion;})
>      (callPackage ../development/cuda-modules/cuda-library-samples/extension.nix {})
> -  ];
> +  ] ++ lib.optionals (config.allowAliases or true) [

TIL, thanks
```
[13:39:55] jringer@jringer-5560-nixos ~/projects/nixpkgs (jringer/auto-add-driver-runpath)
$ nix repl
Welcome to Nix 2.18.1. Type :? for help.

nix-repl> :l
Added 20764 variables.

nix-repl> config.allowAliases
true
```
