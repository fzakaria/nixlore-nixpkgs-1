From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Tue, 24 Oct 2023 21:38:56 +0000
Message-ID: <263203.rc1370844418@nixpkgs.nixlore.dev>
In-Reply-To: <263203.patch.3c1c4b65e9ea@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.patch.3c1c4b65e9ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1370844418
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
> @@ -46,6 +46,29 @@ with lib;
>        wantedBy = [ "sysinit.target" ];
>        aliases = [ "dbus-org.freedesktop.timesync1.service" ];
>        restartTriggers = [ config.environment.etc."systemd/timesyncd.conf".source ];
> +
> +      preStart = let

`preStart` is to `serviceConfig.ExecStartPre` as `script` is to `serviceConfig.ExecStart`. You don't need an extra writeScript here :)
