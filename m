From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tomb: 2.9 -> 2.10
Date: Thu, 09 Nov 2023 17:48:59 +0000
Message-ID: <261750.rc1388370359@nixpkgs.nixlore.dev>
In-Reply-To: <261750.rc1373547881@nixpkgs.nixlore.dev>
References: <261750@nixpkgs.nixlore.dev> <261750.rc1373547881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261750#discussion_r1388370359
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tomb/default.nix b/pkgs/os-specific/linux/tomb/default.nix
> @@ -1,29 +1,42 @@
> [...]
> +, libargon2
> +, lsof
>  , util-linux
>  , e2fsprogs
> -, sudo
> +, testers
> +, nix-update-script
> +, sudoPath ? "/run/wrappers/bin/sudo"

Perhaps a `pkgs.writeShellScript` replacement? A simple script that checks for the existence of the nixos sudo path then tries to use it, and otherwise falls back to the sudo in PATH.
