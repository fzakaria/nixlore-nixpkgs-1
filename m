From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/timesyncd: allow NTP servers advertised by DHCP to be used
Date: Fri, 23 Aug 2024 15:17:30 +0000
Message-ID: <335755.rc1729140517@nixpkgs.nixlore.dev>
In-Reply-To: <335755.patch.24e08d0e9b74@nixpkgs.nixlore.dev>
References: <335755@nixpkgs.nixlore.dev> <335755.patch.24e08d0e9b74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335755#discussion_r1729140517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
> @@ -2,33 +2,50 @@
> [...]
> +        default = null;
> +        type = nullOr (listOf str);
> +        description = ''
> +          The set of NTP servers from which to synchronise.
> +          Setting this option to null will not write NTP= at all within
> +          timesyncd.conf as opposed to setting this option to an empty list
> +          which will write NTP= (empty string) in timesyncd.conf.
> +          See man:timesyncd.conf(5) for details.

```suggestion
          The set of NTP servers from which to synchronise.

          Setting this option to null will not write `NTP=` to the `timesyncd.conf` file
          as opposed to setting this option to an empty list which will write `NTP=`.

          See man:timesyncd.conf(5) for more details.
```
