From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: Fix ShellCheck issues
Date: Thu, 28 Nov 2024 23:27:19 +0000
Message-ID: <357447.rc1862755978@nixpkgs.nixlore.dev>
In-Reply-To: <357447.rc1862712213@nixpkgs.nixlore.dev>
References: <357447@nixpkgs.nixlore.dev> <357447.rc1862712213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357447#discussion_r1862755978
X-GitHub-Login: ambroisie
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

>  I wish mkdir had separate options for "create the entire directory stack if it doesn't exist" and "create only the leaf directory if it doesn't exist".

Isn't that exactly `mkdir -p` and `mkdir` respectively? Or did I misunderstand what you meant?
