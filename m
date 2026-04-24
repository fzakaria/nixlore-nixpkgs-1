From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrazer: allow to configure packages
Date: Fri, 24 Apr 2026 15:59:57 +0000
Message-ID: <394300.rc3138877013@nixpkgs.nixlore.dev>
In-Reply-To: <394300.rc3016884579@nixpkgs.nixlore.dev>
References: <394300@nixpkgs.nixlore.dev> <394300.rc3016884579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394300#discussion_r3138877013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
> @@ -134,6 +133,21 @@ in
> [...]
>        };
> +
> +      packages = {
> +        kernel = lib.mkPackageOption pkgs "openrazer kernel" { } // {
> +          default = config.boot.kernelPackages.openrazer;
> +          defaultText = lib.literalExpression ''
> +            config.boot.kernelPackages.openrazer
> +          '';

Otherwise we have extra newlines.
