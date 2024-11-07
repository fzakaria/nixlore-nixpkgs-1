From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Thu, 07 Nov 2024 12:32:35 +0000
Message-ID: <354161.rc1832605390@nixpkgs.nixlore.dev>
In-Reply-To: <354161.rc1832507560@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.rc1832507560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r1832605390
X-GitHub-Login: Atemu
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

I invite you to try it; it does not work. `find` is historical garbage and even getting the print0 to work wasn't trivial. I was tempted to just use `fd` here.
