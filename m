From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add postgresql wal2json test
Date: Sat, 06 Jul 2024 11:33:43 +0000
Message-ID: <315095.rc1667352978@nixpkgs.nixlore.dev>
In-Reply-To: <315095.rc1627138183@nixpkgs.nixlore.dev>
References: <315095@nixpkgs.nixlore.dev> <315095.rc1627138183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315095#discussion_r1667352978
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal2json.nix b/nixos/tests/postgresql-wal2json.nix
> @@ -0,0 +1,53 @@
> [...]
> +      )
> +    '';
> +  };
> +
> +# By default, create one test per postgresql version
> +in if postgresql == null then builtins.listToAttrs (map makeTestAttribute (builtins.attrNames (import ../../pkgs/servers/sql/postgresql pkgs)))
> +# but if postgresql is set, we're being made as a passthru test for a specific postgres + wal2json version, just run one
> +else makePostgresqlWal2jsonTest "postgresql" postgresql

I can get that to work too by changing it to:

```diff
-  passthru.tests.wal2json = import ../../../../../nixos/tests/postgresql-wal2json.nix {
+  passthru.tests.wal2json = lib.recurseIntoAttrs (callPackage ../../../../../nixos/tests/postgresql-wal2json.nix {
     inherit (stdenv) system;
     inherit postgresql;
-  };
+  });
```

I don't know if it makes sense to do that, but since it seems to work correctly, I'll push up that change.

Thanks for noticing that it was off, appreciated!
