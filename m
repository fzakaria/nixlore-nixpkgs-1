From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl3: avoid transitive gtk dependency
Date: Mon, 02 Jun 2025 20:35:34 +0000
Message-ID: <413222.rc2122105404@nixpkgs.nixlore.dev>
In-Reply-To: <413222.patch.8b825b220a96@nixpkgs.nixlore.dev>
References: <413222@nixpkgs.nixlore.dev> <413222.patch.8b825b220a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413222#discussion_r2122105404
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
> @@ -205,13 +229,15 @@ stdenv.mkDerivation rec {
>      tests = {
>        installed-tests = nixosTests.installed-tests.ibus;
>      };
> +    updateScript = nix-update-script { };

The tests above shouldn't be run on `libOnly` builds, since they don't produce the install tests

This also gives us an excuse to run OfBorg again...weird

```
error: file 'nar/0qlmqx0zzwx915r5byksf3amq1c4k5x78q8pmp4b4r70czqxnp4g.nar?hash=igis2zjnph73mddw7nl80fpf1y14wxjb' does not exist in binary cache 'http://build02.ofborg.org'
copying path '/nix/store/pfaqz742z4f37fyyzw0kzpck6ikf80zv-audit-4.0.3-lib' from 'http://build03.ofborg.org'...
copying path '/nix/store/mr9ir1liiavmh0nf82g6d59j5m4mzd6y-bash-interactive-5.2p37-dev' from 'http://build03.ofborg.org'...
copying path '/nix/store/hrr0b027v6gy4bnzjkx4a7dfbd1lvaz3-source' from 'https://cache.nixos.org'...
copying path '/nix/store/74x4rpqdv48d91w68v868ln2n8kawq93-unbound-1.23.0-lib' from 'http://build03.ofborg.org'...
error: Nix daemon disconnected unexpectedly (maybe it crashed?)
```
