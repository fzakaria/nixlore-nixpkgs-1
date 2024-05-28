From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add postgresql wal2json test
Date: Tue, 28 May 2024 12:13:25 +0000
Message-ID: <315095.rc1617135993@nixpkgs.nixlore.dev>
In-Reply-To: <315095.patch.554ec1c0f044@nixpkgs.nixlore.dev>
References: <315095@nixpkgs.nixlore.dev> <315095.patch.554ec1c0f044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315095#discussion_r1617135993
X-GitHub-Login: SuperSandro2000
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

Can't we use nixosTests here?
