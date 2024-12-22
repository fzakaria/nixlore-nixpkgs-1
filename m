From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: migrate service to jupyter 7 setup
Date: Sun, 22 Dec 2024 13:28:50 +0000
Message-ID: <367106.rc1894933030@nixpkgs.nixlore.dev>
In-Reply-To: <367106.patch.cc109136cd3e@nixpkgs.nixlore.dev>
References: <367106@nixpkgs.nixlore.dev> <367106.patch.cc109136cd3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367106#discussion_r1894933030
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
> @@ -8,23 +8,33 @@ let
> [...]
> -  package = cfg.package;
> +  package = pkgs.python3.withPackages (
> +    ps:
> +    with ps;
> +    [
> +      jupyter
> +
> +    ]

```suggestion
      jupyter
    ]
```
