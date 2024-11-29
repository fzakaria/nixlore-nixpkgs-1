From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: Fix ShellCheck issues
Date: Fri, 29 Nov 2024 01:58:29 +0000
Message-ID: <357447.rc1862834167@nixpkgs.nixlore.dev>
In-Reply-To: <357447.rc1862712213@nixpkgs.nixlore.dev>
References: <357447@nixpkgs.nixlore.dev> <357447.rc1862712213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357447#discussion_r1862834167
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

> I think part of this problem is solved by systemd.tmpfiles, but yes, I'm not aware of a truly central directory creation system.
> 
> Let's revert for now?

Or we can move forward by adding `(umask 022 && mkdir -p /var/cache /var/lib /var/spool)`? See #360022.
