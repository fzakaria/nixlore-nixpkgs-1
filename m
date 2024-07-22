From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sysusers only for sysusers
Date: Mon, 22 Jul 2024 09:09:41 +0000
Message-ID: <328926.rc1686228041@nixpkgs.nixlore.dev>
In-Reply-To: <328926.rc1685755905@nixpkgs.nixlore.dev>
References: <328926@nixpkgs.nixlore.dev> <328926.rc1685755905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328926#discussion_r1686228041
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/sysusers.nix b/nixos/modules/system/boot/systemd/sysusers.nix
> @@ -5,6 +5,8 @@ let
>    cfg = config.systemd.sysusers;
>    userCfg = config.users;
>  
> +  systemUsers = lib.filterAttrs (_username: opts: !opts.isNormalUser) userCfg.users;

What does it mean if a user is not a normal user and not a system user?
