From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/timesyncd: allow NTP servers advertised by DHCP to be used
Date: Sat, 24 Aug 2024 08:03:55 +0000
Message-ID: <335755.rc1729795096@nixpkgs.nixlore.dev>
In-Reply-To: <335755.patch.24e08d0e9b74@nixpkgs.nixlore.dev>
References: <335755@nixpkgs.nixlore.dev> <335755.patch.24e08d0e9b74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335755#discussion_r1729795096
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
> @@ -2,33 +2,55 @@
> [...]
> +          The set of fallback NTP servers from which to synchronise.
> +
> +          Setting this option to null will not write `FallbackNTP=` to the
> +          `timesyncd.conf` file as opposed to setting this option to an empty
> +          list which will write `FallbackNTP=`.
> +
> +          If the option is set to null or an empty list, the compiled-in list of
> +          fallback NTP servers ({0..4}.nixos.pool.ntp.org) will be used.

I just changed `If the option is set to an empty list…` into `If the option is set to null or an empty list…` and tested that assertion.

However, it could be set to `null` but if other drop-in files exist (for example in `/etc/systemd/timesyncd.conf.d/*.conf`), then the statement is false, the fallback servers would be the ones from the drop-in file rather than the compiled-in ones.

Should we rather avoid to (badly attempt to) repeat `systemd` and remove this sentence entirely?
