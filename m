From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sysusers only for sysusers
Date: Sun, 21 Jul 2024 14:50:39 +0000
Message-ID: <328926.rc1685755905@nixpkgs.nixlore.dev>
In-Reply-To: <328926.patch.2ca04530c928@nixpkgs.nixlore.dev>
References: <328926@nixpkgs.nixlore.dev> <328926.patch.2ca04530c928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328926#discussion_r1685755905
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/sysusers.nix b/nixos/modules/system/boot/systemd/sysusers.nix
> @@ -5,6 +5,8 @@ let
>    cfg = config.systemd.sysusers;
>    userCfg = config.users;
>  
> +  systemUsers = lib.filterAttrs (_username: opts: !opts.isNormalUser) userCfg.users;

why not filter for isSystemUser?
