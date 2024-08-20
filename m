From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/timesyncd: allow NTP servers advertised by DHCP to be used
Date: Tue, 20 Aug 2024 08:57:30 +0000
Message-ID: <335755.rc1722950693@nixpkgs.nixlore.dev>
In-Reply-To: <335755.rc1721371329@nixpkgs.nixlore.dev>
References: <335755@nixpkgs.nixlore.dev> <335755.rc1721371329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335755#discussion_r1722950693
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

> > When the empty string is assigned, the list of NTP servers is reset, and all prior assignments will have no effect.

This probably refers to dropins like for service files. eg. if you want to overwrite ExecStart= you first need to set it to empty otherwise systemd thinks it is a list which doesn't work.
