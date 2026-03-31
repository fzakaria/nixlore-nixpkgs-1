From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrazer: allow to configure packages
Date: Tue, 31 Mar 2026 16:06:20 +0000
Message-ID: <394300.rc3016881364@nixpkgs.nixlore.dev>
In-Reply-To: <394300.patch.31ee0ef9843e@nixpkgs.nixlore.dev>
References: <394300@nixpkgs.nixlore.dev> <394300.patch.31ee0ef9843e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394300#discussion_r3016881364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
> @@ -134,6 +133,21 @@ in
> [...]
> +          '';
> +        };
> +        daemon = lib.mkPackageOption pkgs "openrazer-daemon" { } // {
> +          default = pkgs.python3Packages.openrazer-daemon;
> +          defaultText = lib.literalExpression ''
> +            pkgs.python3Packages.openrazer-daemon
> +          '';
> +        };

```suggestion
        daemon = lib.lib.mkPackageOption pkgs [ "python3Packages" "openrazer-daemon" ]
```
