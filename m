From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/timesyncd: allow NTP servers advertised by DHCP to be used
Date: Mon, 19 Aug 2024 08:06:56 +0000
Message-ID: <335755.rc1721371329@nixpkgs.nixlore.dev>
In-Reply-To: <335755.patch.24e08d0e9b74@nixpkgs.nixlore.dev>
References: <335755@nixpkgs.nixlore.dev> <335755.patch.24e08d0e9b74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335755#discussion_r1721371329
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

In `man:timesyncd.conf(5)`, `NTP=`:
> When the empty string is assigned, the list of NTP servers is reset, and all prior assignments will have no effect.

So, should we write `NTP=` in the file:

```shell
# cat /etc/systemd/timesyncd.conf 
[Time]
NTP=
FallbackNTP=0.nixos.pool.ntp.org 1.nixos.pool.ntp.org 2.nixos.pool.ntp.org 3.nixos.pool.ntp.org
```

or remove the empty `NTP=` altogether when `servers` is the empty list:

```shell
# cat /etc/systemd/timesyncd.conf 
[Time]
FallbackNTP=0.nixos.pool.ntp.org 1.nixos.pool.ntp.org 2.nixos.pool.ntp.org 3.nixos.pool.ntp.org
```

What do you suggest?
