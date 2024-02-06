From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Tue, 06 Feb 2024 10:54:48 +0000
Message-ID: <284507.rc1479580219@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1479122163@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1479122163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1479580219
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -170,8 +170,9 @@ in
>          "net.ipv4.conf.all.forwarding" = mkOverride 98 true;
>          "net.ipv4.conf.default.forwarding" = mkOverride 98 true;
>        };
> -      environment.systemPackages = [ cfg.package ]
> -        ++ optional cfg.enableNvidia pkgs.nvidia-docker;
> +      environment.systemPackages = [ cfg.package ];
> +      hardware.nvidia-container-toolkit.enable = lib.mkIf
> +        (cfg.enableNvidia && cfg.package.supports-cdi) true;

I prefer for conflicting settings to be notified to the user. As it is, if you do:

```nix
virtualisation.podman.enableNvidia = true;
hardware.nvidia-container-toolkit.enable = false;
```

You get:

```
error: The option `hardware.nvidia-container-toolkit.enable' has conflicting definition values:
- In `/nix/store/ij5zypsf2hzxa36fwxmlj1rm44cix7y7-source/hulk/hardware-configuration.nix': false
- In `/nix/store/mw5hpnrpnk1hal5n0aqsyzs952b6qkjr-source/nixos/modules/virtualisation/podman/default.nix': true
```

And I think that is good. Another option would be to use `mkDefault` and warn about those conflicting settings to notify the user, but I think this way is enough.
