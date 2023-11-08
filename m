From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: nixos/luks: Allow for many key files
Date: Wed, 08 Nov 2023 02:14:53 +0000
Message-ID: <266169.rc1385873219@nixpkgs.nixlore.dev>
In-Reply-To: <266169.patch.ed9be831da78@nixpkgs.nixlore.dev>
References: <266169@nixpkgs.nixlore.dev> <266169.patch.ed9be831da78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266169#discussion_r1385873219
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -221,33 +241,13 @@ let
> [...]
> +              else ''die "Failed to unlock ${dev.name}"''}
> +            do_open_passphrase
>          fi
> -        '' else ''
> -           if ! try_empty_passphrase; then
> -              do_open_passphrase
> -           fi
> -        ''}

Tried to simplify the logic a bit. Hard to unify all code paths with existing options
