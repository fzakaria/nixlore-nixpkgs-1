From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/throttled: load required kernel module
Date: Wed, 01 Nov 2023 07:51:26 +0000
Message-ID: <264582.rc1378488277@nixpkgs.nixlore.dev>
In-Reply-To: <264582.rc1378391115@nixpkgs.nixlore.dev>
References: <264582@nixpkgs.nixlore.dev> <264582.rc1378391115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264582#discussion_r1378488277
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

> Above this line, systemd is not merged either.

That is different.  Usually, `systemd.packages` and `systemd.services.foo` are not merged.  However, the convention is something like `systemd.services.foo = { ... }` and `hardware.cpu.x86.msr = { ... }`.

> Stylistic choice.

Indeed.
