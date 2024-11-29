From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: Fix ShellCheck issues
Date: Fri, 29 Nov 2024 01:49:18 +0000
Message-ID: <357447.rc1862826807@nixpkgs.nixlore.dev>
In-Reply-To: <357447.rc1862712213@nixpkgs.nixlore.dev>
References: <357447@nixpkgs.nixlore.dev> <357447.rc1862712213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357447#discussion_r1862826807
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -384,14 +384,11 @@ in
> [...]
>            rm -rf /var/cache/cups /var/lib/cups /var/spool/cups
>          '' + ''
> -            mkdir -m 0700 -p /var/cache/cups
> -            mkdir -m 0700 -p /var/spool/cups
> -            mkdir -m 0755 -p ${cfg.tempDir}
> -
> -            mkdir -m 0755 -p /var/lib/cups
> +            (umask 077 && mkdir -p /var/cache/cups /var/spool/cups)

No, that's missing the "if it doesn't exist" part - `mkdir PATH` will *fail* if `PATH` exists. So there's three use cases:

1. `mkdir /parent/child` fails if `/parent` does not exist, or if `/parent/child` already exists, or if for whatever other reason `/parent/child` cannot be created.
2. `mkdir -p /parent/child` fails if `/parent` does not exist *and* cannot be created, or if `/parent` exists and `/parent/child` cannot be created.
3. What we want is something like `mkdir -P /parent/child`, which fails if `/parent` does not exist, or if `/parent` exists and `/parent/child` cannot be created.
