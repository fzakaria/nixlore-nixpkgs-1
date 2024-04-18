From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Thu, 18 Apr 2024 09:26:19 +0000
Message-ID: <279789.rc1570354565@nixpkgs.nixlore.dev>
In-Reply-To: <279789.patch.676a51c41fc8@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.patch.676a51c41fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1570354565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/display.nix b/nixos/modules/services/hardware/display.nix
> @@ -0,0 +1,254 @@
> [...]
> +            }
> +
> +            ${loads}
> +          '';
> +        };
> +      }
> +    )
> +    (lib.mkIf (cfg.edid.packages != null) {

We should probably hide this behind en enable flag. Some modules, eg in nixos-hardware might fill this and having to use mkForce to clear it, is not that nice.
