From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 20 Apr 2024 16:34:21 +0000
Message-ID: <294504.rc1573336054@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1573336054
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
> @@ -0,0 +1,12 @@
> [...]
> +, runCommand
> +}:
> +runCommand "libpq-${postgresql.version}" {
> +  outputs = ["out" "dev"];
> +} ''
> +  ln -s ${postgresql.lib} $out
> +  ln -s ${postgresql.dev} $dev
> +''

Should this be a proper package with `pname`, `version`, `meta` so it's discoverable?
