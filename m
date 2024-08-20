From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/timesyncd: allow NTP servers advertised by DHCP to be used
Date: Tue, 20 Aug 2024 09:03:36 +0000
Message-ID: <335755.rc1722960277@nixpkgs.nixlore.dev>
In-Reply-To: <335755.rc1721371329@nixpkgs.nixlore.dev>
References: <335755@nixpkgs.nixlore.dev> <335755.rc1721371329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335755#discussion_r1722960277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
> @@ -82,8 +93,9 @@ with lib;
>  
>      environment.etc."systemd/timesyncd.conf".text = ''
>        [Time]
> -      NTP=${concatStringsSep " " config.services.timesyncd.servers}
> -      ${config.services.timesyncd.extraConfig}
> +      NTP=${concatStringsSep " " cfg.servers}

> ```shell
> FallbackNTP=0.nixos.pool.ntp.org 1.nixos.pool.ntp.org 2.nixos.pool.ntp.org 3.nixos.pool.ntp.org
> ```

This is already an implied default because of https://github.com/NixOS/nixpkgs/blob/3526bfa2358f19720437a9e0bbf4a302a2f943cb/pkgs/os-specific/linux/systemd/default.nix#L664 https://github.com/systemd/systemd/blob/0197fb599ac4f29871e8ea1923be7b14bbd7bbf0/src/timesync/timesyncd.conf.in#L21



> or remove the empty `NTP=` altogether when `servers` is the empty list:

I think we should remove it because we do not intent do explicitly remove any previously set value.
