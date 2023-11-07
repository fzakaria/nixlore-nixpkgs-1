From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-stage-1: Support for user shells
Date: Tue, 07 Nov 2023 18:29:52 +0000
Message-ID: <262583.rc1385381962@nixpkgs.nixlore.dev>
In-Reply-To: <262583.rc1384854599@nixpkgs.nixlore.dev>
References: <262583@nixpkgs.nixlore.dev> <262583.rc1384854599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262583#discussion_r1385381962
X-GitHub-Login: ElvishJerricco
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

@SuperSandro2000 #266116
