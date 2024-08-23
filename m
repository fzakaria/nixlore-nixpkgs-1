From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/timesyncd: allow NTP servers advertised by DHCP to be used
Date: Fri, 23 Aug 2024 15:19:32 +0000
Message-ID: <335755.rc1729143838@nixpkgs.nixlore.dev>
In-Reply-To: <335755.patch.24e08d0e9b74@nixpkgs.nixlore.dev>
References: <335755@nixpkgs.nixlore.dev> <335755.patch.24e08d0e9b74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335755#discussion_r1729143838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
> @@ -2,33 +2,50 @@
> [...]
> -          In case you want to disable timesyncd altogether, use the `enable` option.
> +          The set of fallback NTP servers from which to synchronise.
> +          Setting this option to null will not write FallbackNTP= at all within
> +          timesyncd.conf as opposed to setting this option to an empty list
> +          which will write FallbackNTP= (empty string) in timesyncd.conf.
> +          See man:timesyncd.conf(5) for details.
> +          If this is set to an empty list, the compiled-in list of NTP servers
> +          ({0..4}.nixos.pool.ntp.org) will be used as last resort.

```suggestion
          The set of fallback NTP servers from which to synchronise.

          Setting this option to null will not write `FallbackNTP=` to the `timesyncd.conf` file 
          as opposed to setting this option to an empty list which will write `FallbackNTP=`.

          If the option is set to an empty list, the compiled-in list of fallback NTP servers
          ({0..4}.nixos.pool.ntp.org) will be used.

          See man:timesyncd.conf(5) for more details.
```
