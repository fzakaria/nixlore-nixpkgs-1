From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add postgresql wal2json test
Date: Tue, 04 Jun 2024 15:35:28 +0000
Message-ID: <315095.rc1626233798@nixpkgs.nixlore.dev>
In-Reply-To: <315095.rc1622698615@nixpkgs.nixlore.dev>
References: <315095@nixpkgs.nixlore.dev> <315095.rc1622698615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315095#discussion_r1626233798
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal2json.nix b/nixos/tests/postgresql-wal2json.nix
> @@ -0,0 +1,53 @@
> [...]
> +      machine.succeed(
> +          "diff ${./postgresql/wal2json/example3.out} /tmp/example3.out"
> +      )
> +    '';
> +  };
> +
> +# By default, create one test per postgresql version
> +in if postgresql == null then pkgs.lib.mapAttrs makePostgresqlWal2jsonTest (import ../../pkgs/servers/sql/postgresql pkgs)

Done, thanks!
