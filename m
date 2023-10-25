From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Wed, 25 Oct 2023 08:24:36 +0000
Message-ID: <263203.rc1371355119@nixpkgs.nixlore.dev>
In-Reply-To: <263203.patch.3c1c4b65e9ea@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.patch.3c1c4b65e9ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1371355119
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
> @@ -46,6 +46,28 @@ with lib;
> [...]
> +        # systemd-timesyncd to resort back to the fallback time.  If
> +        # the file doesn't exist we assume that our current system
> +        # clock is good enough to provide an initial value.
> +        ''
> +          if ! [ -f /var/lib/systemd/timesync/clock ]; then
> +            test -d /var/lib/systemd/timesync || mkdir -p /var/lib/systemd/timesync
> +            touch /var/lib/systemd/timesync/clock
> +          fi

This could be simplified as

```bash
mkdir -p /var/lib/systemd/timesync
if ! [[ -f /var/lib/systemd/timesync/clock ]]; then
    touch /var/lib/systemd/timesync/clock
fi
```

`mkdir -p` already checks if the directory exists before attempting to create it, so there's no need to do that separately.
