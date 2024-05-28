From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add postgresql wal2json test
Date: Tue, 28 May 2024 15:18:35 +0000
Message-ID: <315095.rc1617495928@nixpkgs.nixlore.dev>
In-Reply-To: <315095.patch.554ec1c0f044@nixpkgs.nixlore.dev>
References: <315095@nixpkgs.nixlore.dev> <315095.patch.554ec1c0f044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315095#discussion_r1617495928
X-GitHub-Login: Ma27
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

Is this supposed to be writable? Otherwise you can also use the same file in the next step.
