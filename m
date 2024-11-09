From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Sat, 09 Nov 2024 22:03:37 +0000
Message-ID: <354161.rc1835535057@nixpkgs.nixlore.dev>
In-Reply-To: <354161.rc1832507560@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.rc1832507560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r1835535057
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamspeak3/package.nix b/pkgs/by-name/te/teamspeak3/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    # Run the installer script non-interactively
> +    echo -e '\ny' | PAGER=cat sh -e $src
> +
> +    # Delete unecessary libraries - these are provided by nixos.
> +    pushd TeamSpeak3-Client-linux_amd64/
> +
> +    # I hate `find`.
> +    find . -\( -name '*.so' -or -name '*.so.*' -\) -print0 | xargs -0 rm

I really don't care about this as much as the other thing though, to be honest, so whatever.
