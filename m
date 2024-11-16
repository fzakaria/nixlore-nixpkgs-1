From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.wandb: fix building on x86_64-darwin
Date: Sat, 16 Nov 2024 21:05:37 +0000
Message-ID: <356355.rc1845239195@nixpkgs.nixlore.dev>
In-Reply-To: <356355.patch.4b49bf8d3e0d@nixpkgs.nixlore.dev>
References: <356355@nixpkgs.nixlore.dev> <356355.patch.4b49bf8d3e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356355#discussion_r1845239195
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -178,6 +179,8 @@ buildPythonPackage rec {
>      hatchling
>    ];
>  
> +  buildInputs = lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11;

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
```
