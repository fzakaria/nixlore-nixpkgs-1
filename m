From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evremap: init at 0-unstable-2024-06-17, nixos/evremap: init module
Date: Fri, 08 Nov 2024 07:16:35 +0000
Message-ID: <352720.rc1833816901@nixpkgs.nixlore.dev>
In-Reply-To: <352720.patch.41e907f884b5@nixpkgs.nixlore.dev>
References: <352720@nixpkgs.nixlore.dev> <352720.patch.41e907f884b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352720#discussion_r1833816901
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/evremap.nix b/nixos/modules/services/misc/evremap.nix
> @@ -0,0 +1,167 @@
> [...]
> +      default = { };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.evremap ];
> +
> +    hardware.uinput.enable = lib.mkDefault true;

If this is required for this module to work, mkDefault isn't the right choice.

```suggestion
    hardware.uinput.enable = true;
```
