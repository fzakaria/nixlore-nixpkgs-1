From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages/aliases: init
Date: Wed, 20 Mar 2024 06:43:17 +0000
Message-ID: <297218.rc1531566816@nixpkgs.nixlore.dev>
In-Reply-To: <297218.rc1530904254@nixpkgs.nixlore.dev>
References: <297218@nixpkgs.nixlore.dev> <297218.rc1530904254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297218#discussion_r1531566816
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

applied
