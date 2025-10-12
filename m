From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Sun, 12 Oct 2025 12:42:47 +0000
Message-ID: <341129.rc2423883271@nixpkgs.nixlore.dev>
In-Reply-To: <341129.patch.12797f613455@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev> <341129.patch.12797f613455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#discussion_r2423883271
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-domU.nix b/nixos/modules/virtualisation/xen-domU.nix
> @@ -1,23 +1,107 @@
> [...]
> +        packages = [ cfg.package ];
> +        services.xen-guest-agent.wantedBy = [ "multi-user.target" ];
> +      };
> +    }
> +    (mkIf (!agentOnly) {
> +      boot = {
> +        # PV/PVH guests are booted by the hypervisor, so we don't need a bootloader.
> +        loader.grub.device = optionalString isPV "nodev";

Here, `nodev` is fine for both Dom0-managed kernels and PvGrub, but setting this option this way would blast the build on the HVM side—The user might already set `boot.loader.grub.device` to a valid block device, most likely `/dev/xvda`.

```
       error: The option `boot.loader.grub.device' has conflicting definition values:
       - In `/nix/store/14z5n90qjnrl4zqrq6xh272rfi97ig2a-source/boot.nix': "/dev/xvda"
       - In `/nix/store/gb94ag6608gd4lf8l8l85h4a00wkzm3z-source/nixos/modules/virtualisation/xen-domU.nix': ""
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

Maybe we should go for `mkIf` here? `optionalString` left us an empty string here and can cause conflict.
