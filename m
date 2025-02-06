From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql/citus: fix syscall filter and add test
Date: Thu, 06 Feb 2025 20:50:10 +0000
Message-ID: <379769.rc1945416626@nixpkgs.nixlore.dev>
In-Reply-To: <379769.rc1945386286@nixpkgs.nixlore.dev>
References: <379769@nixpkgs.nixlore.dev> <379769.rc1945386286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379769#discussion_r1945416626
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/citus.nix b/nixos/tests/postgresql/citus.nix
> @@ -0,0 +1,165 @@
> [...]
> +lib.dontRecurseIntoAttrs (
> +  lib.concatMapAttrs (n: p: { ${n} = makeTestFor p; }) (
> +    lib.filterAttrs (_: p: !p.pkgs.citus.meta.broken) pkgs.postgresqlVersions
> +  )
> +  // {
> +    passthru.override = p: makeTestFor p;
> +  }
> +)

@wolfgangwalther looks like that wasn't merged into `master` yet. Are you suggesting I rebase this onto `staging`?
