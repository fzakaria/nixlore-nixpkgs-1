From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Insync: bugfix of 3.8.6.50504, and upgrade to 3.8.7.50516
Date: Fri, 19 Jan 2024 13:12:54 +0000
Message-ID: <279426.rc1458986440@nixpkgs.nixlore.dev>
In-Reply-To: <279426.rc1458053341@nixpkgs.nixlore.dev>
References: <279426@nixpkgs.nixlore.dev> <279426.rc1458053341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279426#discussion_r1458986440
X-GitHub-Login: hellwolf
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

you could be right. let me test it when home folder of it is empty.
