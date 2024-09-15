From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Sun, 15 Sep 2024 20:43:04 +0000
Message-ID: <341421.rc1760323453@nixpkgs.nixlore.dev>
In-Reply-To: <341421.patch.0c4776764125@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev> <341421.patch.0c4776764125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#discussion_r1760323453
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -188,10 +188,17 @@ let
> [...]
> -        exit 1
> +        my_path="$(readlink -f -- "$0")"
> +        on_path="$(readlink -f -- "$(which pg_config)")"
> +        if [[ "$my_path" == "$on_path" ]]; then
> +          echo The real pg_config can be found in the -dev output.
> +          exit 1
> +        else
> +          # There is a different pg_config in PATH, let's call this instead.

I think the builder or the script itself should mention why this works as explained in the commit message. If the other lines get touched later on, this will be too hard to find otherwise.
