From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/throttled: load required kernel module
Date: Wed, 01 Nov 2023 04:53:03 +0000
Message-ID: <264582.rc1378391115@nixpkgs.nixlore.dev>
In-Reply-To: <264582.patch.1391725fb5ae@nixpkgs.nixlore.dev>
References: <264582@nixpkgs.nixlore.dev> <264582.patch.1391725fb5ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264582#discussion_r1378391115
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/throttled.nix b/nixos/modules/services/hardware/throttled.nix
> @@ -27,6 +27,7 @@ in {
>        then pkgs.writeText "throttled.conf" cfg.extraConfig
>        else "${pkgs.throttled}/etc/throttled.conf";
>  
> +    hardware.cpu.x86.msr.enable = true;

Is it better to merge these two configs into `hardware.cpu.x86.msr = { ... }`?
