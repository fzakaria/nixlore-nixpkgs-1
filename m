From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.dtc: fix build
Date: Tue, 07 May 2024 20:10:48 +0000
Message-ID: <309929.rc1593012209@nixpkgs.nixlore.dev>
In-Reply-To: <309929.patch.13efe012c484@nixpkgs.nixlore.dev>
References: <309929@nixpkgs.nixlore.dev> <309929.patch.13efe012c484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309929#discussion_r1593012209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
> @@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://git.kernel.org/pub/scm/utils/dtc/dtc.git/patch/?id=3fbfdd08afd2a7a25b27433f6f5678c0fe694721";
>        hash = "sha256-skK8m1s4xkK6x9AqzxiEK+1uMEmS27dBI1CdEXNFTfU=";
>      })
> -  ];
> +  ] ++ (lib.optional stdenv.hostPlatform.isStatic ./fixstatic.patch);

```suggestion
  ] ++ lib.optional stdenv.hostPlatform.isStatic ./fixstatic.patch;
```
