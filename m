From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add postgresql wal2json test
Date: Tue, 28 May 2024 12:16:02 +0000
Message-ID: <315095.rc1617139511@nixpkgs.nixlore.dev>
In-Reply-To: <315095.rc1617135993@nixpkgs.nixlore.dev>
References: <315095@nixpkgs.nixlore.dev> <315095.rc1617135993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315095#discussion_r1617139511
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/wal2json.nix b/pkgs/servers/sql/postgresql/ext/wal2json.nix
> @@ -20,6 +20,11 @@ stdenv.mkDerivation rec {
>      install -D -t $out/share/postgresql/extension sql/*.sql
>    '';
>  
> +  passthru.tests.wal2json = import ../../../../../nixos/tests/postgresql-wal2json.nix {
> +    inherit (stdenv) system;
> +    inherit postgresql;
> +  };

No, not really, because that would include the tests for all postgres versions in the `.tests` attribute for a specific version.

Also see `postgresql/generic.nix` which does the same.
