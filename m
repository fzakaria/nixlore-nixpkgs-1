From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-stage-1: Support for user shells
Date: Tue, 07 Nov 2023 12:43:34 +0000
Message-ID: <262583.rc1384854599@nixpkgs.nixlore.dev>
In-Reply-To: <262583.patch.22325ce016ee@nixpkgs.nixlore.dev>
References: <262583@nixpkgs.nixlore.dev> <262583.patch.22325ce016ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262583#discussion_r1384854599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
> @@ -164,13 +164,12 @@ in
> [...]
> -
> -      {
> -        assertion = config.boot.initrd.systemd.enable -> cfg.shell == null;
> -        message = "systemd stage 1 does not support boot.initrd.network.ssh.shell";
> -      }
>      ];
>  
> +    warnings = lib.optional (config.boot.initrd.systemd.enable -> cfg.shell != null) ''

I don't think this is correct and triggers by accident for me

```
nix-repl> nixosConfigurations.hydrogen.config.boot.initrd.systemd.enable -> nixosConfigurations.hydrogen.config.boot.initrd.network.ssh.shell != null
true

nix-repl> nixosConfigurations.hydrogen.config.boot.initrd.network.ssh.shell
null

nix-repl> nixosConfigurations.hydrogen.config.boot.initrd.systemd.enable
false
```
