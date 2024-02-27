From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.ibis-framework: 7.1.0 -> 8.0.0
Date: Tue, 27 Feb 2024 14:11:18 +0000
Message-ID: <288207.rc1504301352@nixpkgs.nixlore.dev>
In-Reply-To: <288207.rc1495126320@nixpkgs.nixlore.dev>
References: <288207@nixpkgs.nixlore.dev> <288207.rc1495126320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288207#discussion_r1504301352
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -94,25 +96,24 @@ buildPythonPackage rec {
> [...]
> -  ]
> -  ++ pooch.optional-dependencies.progress
> -  ++ pooch.optional-dependencies.xxhash;
> +  ];
>  
>    nativeCheckInputs = [
>      pytestCheckHook
> +    black

In https://github.com/NixOS/nixpkgs/pull/274092#issuecomment-1858157156, @SuperSandro2000 said, 
> It reduces the amount of rebuilds triggered and by that potential breakages when bumping linters. It is nice that people want to keep high quality code but if we update e.g. black and a new rule breaks many things that is just plain annoying and unnecessary. Hence if the linters are not touching our code, the rule of thumb is to always remove them to keep maintenance required lower.

I agree with this opinion.
