From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/amdvlk: init module
Date: Sat, 08 Jun 2024 19:04:13 +0000
Message-ID: <318175.rc1632091264@nixpkgs.nixlore.dev>
In-Reply-To: <318175.patch.56123e0d5b87@nixpkgs.nixlore.dev>
References: <318175@nixpkgs.nixlore.dev> <318175.patch.56123e0d5b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318175#discussion_r1632091264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdvlk.nix b/nixos/modules/services/hardware/amdvlk.nix
> @@ -0,0 +1,65 @@
> [...]
> +        driSupport = lib.mkDefault true;
> +        extraPackages = [ cfg.package ];
> +      }
> +      (lib.mkIf cfg.support32Bit.enable {
> +        driSupport32Bit = lib.mkDefault true;
> +        extraPackages32 = [ cfg.support32Bit.package ];
> +      })
> +    ];

```suggestion
    hardware.opengl = {
      enable = true;
      driSupport = true;
      extraPackages = [ cfg.package ];
      driSupport32Bit = lib.mkIf cfg.support32Bit.enable true;
      extraPackages32 = [ cfg.support32Bit.package ];
    }
```
extraPackages32 is completely unused, if driSupport32Bit is false.
Also we don't need to use mkDefault because we want to enable those options if the module is enabled and people should know, if they are disabled
