From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gradle.fetchDeps,shattered-pixel-dungeon}: fix eval on Nix 2.3.18
Date: Mon, 22 Jul 2024 18:22:40 +0000
Message-ID: <329212.rc1686973498@nixpkgs.nixlore.dev>
In-Reply-To: <329212.patch.2b7232de1eac@nixpkgs.nixlore.dev>
References: <329212@nixpkgs.nixlore.dev> <329212.patch.2b7232de1eac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329212#discussion_r1686973498
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
> @@ -123,10 +123,15 @@ let
> [...]
>              fileList = builtins.filter (x: lib.hasPrefix xmlBase x && x != url) (builtins.attrNames finalData);
>              jarPomList = map parseArtifactUrl fileList;
> -            sortedJarPomList =
> -              lib.sort
> -                (a: b: lib.splitVersion a.version < lib.splitVersion b.version)
> -                jarPomList;
> +
> +            a-before-b = a: b:

As the commit notes, this is inspired by [`pkgs/applications/science/math/mathematica/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/math/mathematica/default.nix#L53-L58).
