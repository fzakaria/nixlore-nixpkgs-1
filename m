From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Sat, 17 Feb 2024 20:03:25 +0000
Message-ID: <282022.rc1493396624@nixpkgs.nixlore.dev>
In-Reply-To: <282022.r1886936604@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev> <282022.r1886936604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1493396624
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -239,6 +239,8 @@ in
>        '';
>      };
>  
> +    boot.initrd.gptAutoRoot.enable = lib.mkEnableOption (lib.mdDoc "systemd-gpt-auto-generator for the root file system");

Maybe we should put this in `boot.initrd.systemd` since this will only ever work with the systemd initrd? I would also prefer if this was called `gptAutoGenerator` because then it's more obvious where this functionality comes from (most importantly, that it's not an abstraction we've built ourselves).
