From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 24.1.6 -> 24.2.1, now with 100% less Libgbm Thing(tm)
Date: Mon, 05 Aug 2024 12:18:29 +0000
Message-ID: <332413.rc1704026675@nixpkgs.nixlore.dev>
In-Reply-To: <332413.rc1704018002@nixpkgs.nixlore.dev>
References: <332413@nixpkgs.nixlore.dev> <332413.rc1704018002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332413#discussion_r1704026675
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/common.nix b/pkgs/development/libraries/mesa/common.nix
> @@ -1,18 +1,18 @@
> -{ lib, fetchurl }:
> +{ lib, fetchFromGitLab }:
>  # When updating this package, please verify at least these build (assuming x86_64-linux):
>  # nix build .#mesa .#pkgsi686Linux.mesa .#pkgsCross.aarch64-multiplatform.mesa .#pkgsMusl.mesa
>  # Ideally also verify:
>  # nix build .#legacyPackages.x86_64-darwin.mesa .#legacyPackages.aarch64-darwin.mesa

If you took `pkgsi686Linux` etc. as arguments they’d still only be instantiated if you evaluated `passthru.tests`, wouldn’t they?

Edit: Oh, or I guess you’re worried about Hydra?
