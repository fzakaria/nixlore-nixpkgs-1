From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Tue, 03 Sep 2024 11:59:36 +0000
Message-ID: <336983.rc1741932013@nixpkgs.nixlore.dev>
In-Reply-To: <336983.rc1741779432@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.rc1741779432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1741932013
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/dm-verity.nix b/nixos/modules/system/boot/systemd/dm-verity.nix
> @@ -0,0 +1,57 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = initrdCfg.enable -> config.boot.initrd.systemd.enable;
> +        message = ''
> +          'boot.initrd.systemd.dmVerity.enable' requires 'boot.initrd.systemd.enable' to be enabled.
> +        '';
> +      }
> +    ];

I think it's better to have the assertion here rather than silently not do anything, or what's your point for dropping it?
