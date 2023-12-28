From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: provide multiple versions
Date: Thu, 28 Dec 2023 03:41:53 +0000
Message-ID: <276292.rc1437356036@nixpkgs.nixlore.dev>
In-Reply-To: <276292.rc1435900445@nixpkgs.nixlore.dev>
References: <276292@nixpkgs.nixlore.dev> <276292.rc1435900445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276292#discussion_r1437356036
X-GitHub-Login: aaronjanse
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

Oops, I didn't see that the version still needs to be split.

Do we think a lot of users are using specific overrides? I don't want to break users' setups if that's the case
