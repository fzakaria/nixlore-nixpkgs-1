From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Wed, 04 Sep 2024 16:11:30 +0000
Message-ID: <336983.rc1744072684@nixpkgs.nixlore.dev>
In-Reply-To: <336983.rc1741779432@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.rc1741779432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1744072684
X-GitHub-Login: philiptaron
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

Agree with @msanft here.
