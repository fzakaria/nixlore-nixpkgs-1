From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sysusers only for sysusers
Date: Sun, 21 Jul 2024 17:06:20 +0000
Message-ID: <328926.rc1685779161@nixpkgs.nixlore.dev>
In-Reply-To: <328926.rc1685755905@nixpkgs.nixlore.dev>
References: <328926@nixpkgs.nixlore.dev> <328926.rc1685755905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328926#discussion_r1685779161
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/sysusers.nix b/nixos/modules/system/boot/systemd/sysusers.nix
> @@ -5,6 +5,8 @@ let
>    cfg = config.systemd.sysusers;
>    userCfg = config.users;
>  
> +  systemUsers = lib.filterAttrs (_username: opts: !opts.isNormalUser) userCfg.users;

Filtering for isSystemUser is actually not enough because we only assert for effective system users (which also includes users with a uid < 1000). `!isNormalUser` is thus the most reliable way to figure out if a user is a system user.
