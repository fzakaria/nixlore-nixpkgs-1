From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.postgresql.*: fix eval
Date: Mon, 20 Jan 2025 13:29:55 +0000
Message-ID: <375292.rc1922407910@nixpkgs.nixlore.dev>
In-Reply-To: <375292.rc1922217262@nixpkgs.nixlore.dev>
References: <375292@nixpkgs.nixlore.dev> <375292.rc1922217262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375292#discussion_r1922407910
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/anonymizer.nix b/nixos/tests/postgresql/anonymizer.nix
> @@ -109,7 +109,7 @@ let
>  in
>  lib.recurseIntoAttrs (
>    lib.concatMapAttrs (n: p: { ${n} = makeTestFor p; }) (
> -    lib.filterAttrs (_: p: !p.pkgs.anonymizer.meta.broken) pkgs.postgresqlVersions
> +    lib.filterAttrs (_: p: lib.getName p == "postgresql" && !p.pkgs.anonymizer.meta.broken) pkgs.postgresqlVersions

Fair point. I figured that the intent of my solution was cleaner, but yeah, your's is more correct, so I decided to go with that.
