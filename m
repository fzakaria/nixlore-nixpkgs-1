From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassandra.tests: fix the eval
Date: Sat, 05 Jul 2025 05:52:21 +0000
Message-ID: <422612.rc2186786703@nixpkgs.nixlore.dev>
In-Reply-To: <422612.patch.2815b62dd30a@nixpkgs.nixlore.dev>
References: <422612@nixpkgs.nixlore.dev> <422612.patch.2815b62dd30a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422612#discussion_r2186786703
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
> @@ -118,7 +118,7 @@ stdenv.mkDerivation rec {
>    passthru = {
>      tests =
>        let
> -        test = nixosTests."cassandra_${generation}";
> +        test = nixosTests.cassandra;

use finalAttrs and override nixosTests.cassandra with {cassandra  = finalAttrs.finalPackage;}
