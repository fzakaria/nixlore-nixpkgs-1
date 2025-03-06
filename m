From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix cross for FreeBSD
Date: Thu, 06 Mar 2025 21:25:05 +0000
Message-ID: <387727.rc1984073096@nixpkgs.nixlore.dev>
In-Reply-To: <387727.patch.247053e4accc@nixpkgs.nixlore.dev>
References: <387727@nixpkgs.nixlore.dev> <387727.patch.247053e4accc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387727#discussion_r1984073096
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -377,6 +387,20 @@ let
>            # to their own output for installation, will then fail to find "postgres" during linking.
>            substituteInPlace "$dev/lib/pgxs/src/Makefile.port" \
>              --replace-fail '-bundle_loader $(bindir)/postgres' "-bundle_loader $out/bin/postgres"
> +        ''
> +        + lib.optionalString (stdenv'.hostPlatform != stdenv.buildPlatform) ''

This check can be "weakend" to use `canExecute`. Whenever you can execute pg_config, you don't need any of the wrapper.

Edit: This is the case of pkgsStatic, for example.
