From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: provide multiple versions
Date: Mon, 25 Dec 2023 00:56:58 +0000
Message-ID: <276292.rc1435900445@nixpkgs.nixlore.dev>
In-Reply-To: <276292.patch.ef321a0ed68c@nixpkgs.nixlore.dev>
References: <276292@nixpkgs.nixlore.dev> <276292.patch.ef321a0ed68c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276292#discussion_r1435900445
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

Would it be possible to change `version` to look like `1.20.2-234` instead of `1.20.2.234`?

That would eliminate the parsing logic, and I think it could be a easier for users (who may be confused by the extra decimal point)
