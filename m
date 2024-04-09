From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vmTools: misc debian tool improvements
Date: Tue, 09 Apr 2024 16:27:01 +0000
Message-ID: <264147.rc1557957739@nixpkgs.nixlore.dev>
In-Reply-To: <264147.rc1554060519@nixpkgs.nixlore.dev>
References: <264147@nixpkgs.nixlore.dev> <264147.rc1554060519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264147#discussion_r1557957739
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -72,8 +72,8 @@ rec {
>  
>      for o in $(cat /proc/cmdline); do
>        case $o in
> -        mountDisk=1)
> -          mountDisk=1
> +        mountDisk=*)
> +          mountDisk=''${mountDisk#mountDisk=}

Thanks. I learned something this morning!

That syntax is not great, for sure, and it's not helped that $$ (which says it makes the next $ not have any "special meaning") produces `$$` not `$`, which I expected it did.
