From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add postgresql wal2json test
Date: Tue, 04 Jun 2024 15:17:50 +0000
Message-ID: <315095.rc1626204188@nixpkgs.nixlore.dev>
In-Reply-To: <315095.rc1617495928@nixpkgs.nixlore.dev>
References: <315095@nixpkgs.nixlore.dev> <315095.rc1617495928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315095#discussion_r1626204188
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal2json.nix b/nixos/tests/postgresql-wal2json.nix
> @@ -0,0 +1,53 @@
> [...]
> +        };
> +      };
> +    };
> +
> +    testScript = ''
> +      machine.wait_for_unit("postgresql")
> +      machine.succeed(
> +          "cp ${./postgresql/wal2json/example2.sql} /tmp/example2.sql"

Originally the filepath was included in test output, so I was copying it to a deterministic location.

I've since updated the psql commandline to include `-q` (`--quiet`), which removes that output, so I've updated it to remove this `cp`.

Thanks for catching that!
