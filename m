From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.rum: 1.3.13 -> 1.3.14
Date: Sun, 13 Oct 2024 23:01:48 +0000
Message-ID: <348364.rc1798614063@nixpkgs.nixlore.dev>
In-Reply-To: <348364.patch.ed1c5625be38@nixpkgs.nixlore.dev>
References: <348364@nixpkgs.nixlore.dev> <348364.patch.ed1c5625be38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348364#discussion_r1798614063
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/rum.nix b/pkgs/servers/sql/postgresql/ext/rum.nix
> @@ -21,11 +27,38 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    dontUnpack = true;
> +    doCheck = true;
> +    nativeCheckInputs = [
> +      postgresqlTestHook
> +      (postgresql.withPackages (_: [ finalAttrs.finalPackage ]))
> +    ];
> +    postgresqlTestUserOptions = "LOGIN SUPERUSER";

    failureHook = "postgresqlStop";

in case something fails before `checkPhase`
