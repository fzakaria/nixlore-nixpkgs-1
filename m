From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.6.1, nixos/turborepo-remote-cache: init
Date: Wed, 24 Dec 2025 20:40:53 +0000
Message-ID: <405218.rc2646239865@nixpkgs.nixlore.dev>
In-Reply-To: <405218.patch.3d8829a3216d@nixpkgs.nixlore.dev>
References: <405218@nixpkgs.nixlore.dev> <405218.patch.3d8829a3216d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405218#discussion_r2646239865
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/turborepo-remote-cache.nix b/nixos/modules/services/development/turborepo-remote-cache.nix
> @@ -0,0 +1,133 @@
> [...]
> +      description = ''
> +        Open ports in the firewall for turborepo-remote-cache daemon.
> +      '';
> +    };
> +  };
> +
> +  config = {
> +    systemd.services.turborepo-remote-cache = {

This should be

```
config = mkMerge [
  (mkIf cfg.enable {
    systemd.services.turborepo-remote-cache = { ... };
    networking.firewall.allowedTCPPorts = ...;
  })
];
```

I just nixpkgs-reviewed this one and I'm getting turborepo-remote-cache starting in tests for dockerTools and other things...
