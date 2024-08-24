From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/timesyncd: allow NTP servers advertised by DHCP to be used
Date: Sat, 24 Aug 2024 09:38:13 +0000
Message-ID: <335755.rc1729877267@nixpkgs.nixlore.dev>
In-Reply-To: <335755.rc1721371329@nixpkgs.nixlore.dev>
References: <335755@nixpkgs.nixlore.dev> <335755.rc1721371329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335755#discussion_r1729877267
X-GitHub-Login: datafoo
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

I would like the advice from systemd experts.

It seems that my worries about drop-ins are not justified after all.

> When the empty string is assigned, the list of NTP servers is reset, and all prior assignments will have no effect.

I believe there will be no differences between writing `NTP=` or not writing `NTP=` at all despite the systemd documentation. That is because we are configuring the "main configuration file" which has lower precedence and therefore, there are no prior assignments. See `CONFIGURATION DIRECTORIES AND PRECEDENCE` in man:timesyncd.conf(5).

Do you agree, should I remove the possibility to set null?
