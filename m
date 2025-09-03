From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yubikey-manager: init
Date: Wed, 03 Sep 2025 11:14:53 +0000
Message-ID: <425142.rc2318641264@nixpkgs.nixlore.dev>
In-Reply-To: <425142.patch.ee651b16cb7d@nixpkgs.nixlore.dev>
References: <425142@nixpkgs.nixlore.dev> <425142.patch.ee651b16cb7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425142#discussion_r2318641264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/yubikey-manager.nix b/nixos/modules/programs/yubikey-manager.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    # The udev rules we want aren't included in the yubikey-manager package, but
> +    # we can get them from yubikey-personalization.
> +    services.udev.packages = [ pkgs.yubikey-personalization ];

```suggestion
    services = {
      pcscd.enable = true;

      # The udev rules we want aren't included in the yubikey-manager package, but
      # we can get them from yubikey-personalization.
      udev.packages = [ pkgs.yubikey-personalization ];
    };
```

Got this from my config, without not all functions in yubikey-managher function.
