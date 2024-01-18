From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Insync: bugfix of 3.8.6.50504, and upgrade to 3.8.7.50516
Date: Thu, 18 Jan 2024 22:43:29 +0000
Message-ID: <279426.rc1458053341@nixpkgs.nixlore.dev>
In-Reply-To: <279426.patch.f7b7bf991245@nixpkgs.nixlore.dev>
References: <279426@nixpkgs.nixlore.dev> <279426.patch.f7b7bf991245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279426#discussion_r1458053341
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/insync/package.nix b/pkgs/by-name/in/insync/package.nix
> @@ -71,47 +81,42 @@ let
> [...]
> +        shift
> +        set -- start --no-daemon "$@"
> +    elif [ "$1" == start_daemon ]; then
> +        shift
> +        set -- start "$@"
> +    fi
> +
> +    LC_TIME=C exec /usr/lib/insync/insync "$@" &>>~/.config/Insync/out.txt

this doesn't look correct to me.
```console
$ ./results/insync/bin/insync 
/nix/store/vd7cahahwmv0dwyzs2wc56hv0vjhqjim-insync-wrapper.sh: line 16: /home/anna/.config/Insync/out.txt: No such file or directory
```
