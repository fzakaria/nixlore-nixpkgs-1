From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Tue, 17 Sep 2024 20:06:32 +0000
Message-ID: <341421.rc1763911260@nixpkgs.nixlore.dev>
In-Reply-To: <341421.rc1763796069@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev> <341421.rc1763796069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#discussion_r1763911260
X-GitHub-Login: wolfgangwalther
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

Ah, good catch, yes. I rewrote the script a bit, so that *any* error for `type` or any of the two `readlink`s will automatically branch to the "The real pg_config..." message.

WDYT?
