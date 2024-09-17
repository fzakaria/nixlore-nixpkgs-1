From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Tue, 17 Sep 2024 19:33:25 +0000
Message-ID: <341421.rc1763796069@nixpkgs.nixlore.dev>
In-Reply-To: <341421.patch.0c4776764125@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev> <341421.patch.0c4776764125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#discussion_r1763796069
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/pg_config.sh b/pkgs/servers/sql/postgresql/pg_config.sh
> @@ -0,0 +1,32 @@
> [...]
> +# If this script is called directly, we can't do anything except to error out.
> +
> +# path of *this* script
> +my_path="$(readlink -f -- "$0")"
> +# path of pg_config on PATH
> +on_path="$(readlink -f -- "$(type -P pg_config)")"
> +
> +if [[ "$my_path" == "$on_path" ]]; then

Ehm no that I see it, this doesn't take the case into account where `postgresql` is not in PATH, i.e. when I did `./result/bin/pg_config `locally, I just got a `1` as exit code in line 21, we want a reasonable output here as well I'd say.
