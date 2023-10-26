From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Thu, 26 Oct 2023 09:25:34 +0000
Message-ID: <263462.rc1372862062@nixpkgs.nixlore.dev>
In-Reply-To: <263462.patch.b3c1d8c9aea8@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev> <263462.patch.b3c1d8c9aea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#discussion_r1372862062
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activatable-system.nix b/nixos/modules/system/activation/activatable-system.nix
> @@ -60,6 +62,17 @@ in
> [...]
>        '';
>      };
> +    system.rebuildable = lib.mkOption {
> +      type = lib.types.bool;
> +      default = true;
> +      description = lib.mdDoc ''
> +        Exclude switch-to-confguration.pl from toplevel, rendering the system
> +        unable to be re-built via `nixos-rebuild.

```suggestion
        Whether to include the capability to switch configurations without reboot.
        
        Disabling this makes the system unable to be reconfigured via `nixos-rebuild switch`.
```

- Describe what it does instead of why you added it
- I believe it could still be booted into a new configuration as in `nixos-rebuild boot` (e.g. a specialisation or hardware appliance updated with Nix)
- Missing backtick
