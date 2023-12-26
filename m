From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: provide multiple versions
Date: Tue, 26 Dec 2023 20:22:46 +0000
Message-ID: <276292.rc1436602170@nixpkgs.nixlore.dev>
In-Reply-To: <276292.rc1435900445@nixpkgs.nixlore.dev>
References: <276292@nixpkgs.nixlore.dev> <276292.rc1435900445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276292#discussion_r1436602170
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
> @@ -1,50 +1,69 @@
> [...]
> +
> +      src =
> +        let
> +          mcVersion = lib.versions.pad 3 version;
> +          buildNum = builtins.elemAt (lib.splitVersion version) 3;
> +        in
> +        fetchurl {
> +          url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";

That sounds like a great idea!
My goal was, to firstly migrating the package 1:1 before changing it's logic.
One disadvantage I can think of: we would break setups, using some very specific overrides.

I will add it to my PR.
