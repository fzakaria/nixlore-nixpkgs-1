From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-utils: add perlPackages.FileMimeInfo to xdg-mime-prologue
Date: Fri, 01 Mar 2024 12:47:11 +0000
Message-ID: <291692.rc1508937524@nixpkgs.nixlore.dev>
In-Reply-To: <291692.patch.d2982ac5290a@nixpkgs.nixlore.dev>
References: <291692@nixpkgs.nixlore.dev> <291692.patch.d2982ac5290a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291692#discussion_r1508937524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -120,7 +120,11 @@ let
> [...]
>          "$KTRADER" = true;
>        };
> -      prologue = commonPrologue;
> +      prologue = "${writeText "xdg-mime-prologue" ''
> +        export PERL5LIB=${with perlPackages; makePerlPath [ FileMimeInfo ]}
> +        export PATH=$PATH:${lib.makeBinPath [ coreutils perlPackages.FileMimeInfo ]}
> +      ''}";
> +

```suggestion
```
