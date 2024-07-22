From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gradle.fetchDeps,shattered-pixel-dungeon}: fix eval on Nix 2.3.18
Date: Mon, 22 Jul 2024 21:13:59 +0000
Message-ID: <329212.rc1687149200@nixpkgs.nixlore.dev>
In-Reply-To: <329212.patch.2b7232de1eac@nixpkgs.nixlore.dev>
References: <329212@nixpkgs.nixlore.dev> <329212.patch.2b7232de1eac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329212#discussion_r1687149200
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
> @@ -123,10 +123,15 @@ let
> [...]
> -              lib.sort
> -                (a: b: lib.splitVersion a.version < lib.splitVersion b.version)
> -                jarPomList;
> +
> +            a-before-b = a: b:
> +              let as      = lib.splitVersion a.version;
> +                  bs      = lib.splitVersion b.version;
> +                  n       = lib.min (lib.length as) (lib.length bs);

how will this deal with comparing e.g. `2.3.5` and `2.3`?
