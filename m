From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vmTools: misc debian tool improvements
Date: Fri, 05 Apr 2024 17:53:37 +0000
Message-ID: <264147.rc1554060519@nixpkgs.nixlore.dev>
In-Reply-To: <264147.patch.5a4f40797c98@nixpkgs.nixlore.dev>
References: <264147@nixpkgs.nixlore.dev> <264147.patch.5a4f40797c98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264147#discussion_r1554060519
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

What's with the doubled single quotes here? I don't think that's going to change how bash interprets the rest of the line...?
