From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Handle too-long tmpdir paths on macOS
Date: Thu, 25 Jan 2024 13:39:55 +0000
Message-ID: <283406.rc1466394619@nixpkgs.nixlore.dev>
In-Reply-To: <283406.rc1466378817@nixpkgs.nixlore.dev>
References: <283406@nixpkgs.nixlore.dev> <283406.rc1466378817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283406#discussion_r1466394619
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -407,6 +407,16 @@ fi
>  
>  tmpDir=$(mktemp -t -d nixos-rebuild.XXXXXX)
>  
> +# macOS sets the TMPDIR to /var/folders/ab/abcdef.../A as a per-user setting
> +# to improve security. However, this does not play well with SSH control paths:
> +# unix_listener: path "/var/folders/ab/abcdef.../T/nixos-rebuild...." too long
> +# for Unix domain socket
> +# Unset TMPDIR in this case

I tested it, empty and unset are the same:

```
$ export TMPDIR=~
$ TMPDIR='' mktemp -t -d nixos-rebuild.XXXXXX
/tmp/nixos-rebuild.SyuD4v
$ TMPDIR= mktemp -t -d nixos-rebuild.XXXXXX
/tmp/nixos-rebuild.SURHaX
$ unset TMPDIR
$ mktemp -t -d nixos-rebuild.XXXXXX
/tmp/nixos-rebuild.PAp6SN
```
