From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitsandbytes: do not require cuda for non cuda build
Date: Sat, 23 Aug 2025 22:04:27 +0000
Message-ID: <424174.rc2296343795@nixpkgs.nixlore.dev>
In-Reply-To: <424174.patch.313223a967f6@nixpkgs.nixlore.dev>
References: <424174@nixpkgs.nixlore.dev> <424174.patch.313223a967f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424174#discussion_r2296343795
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
> @@ -48,73 +46,71 @@ let
> [...]
> +
> +    dependencies = [
> +      scipy
> +      torch
> +    ];
>  
> -  doCheck = false; # tests require CUDA and also GPU access
> +    doCheck = false;

There should probably be a comment explaining why tests are disabled, so better to update than remove the previous one
