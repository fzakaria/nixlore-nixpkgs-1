From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: use `models-dev` package instead of fetching from online api
Date: Mon, 14 Jul 2025 13:41:35 +0000
Message-ID: <425045.rc2204979079@nixpkgs.nixlore.dev>
In-Reply-To: <425045.rc2204969196@nixpkgs.nixlore.dev>
References: <425045@nixpkgs.nixlore.dev> <425045.rc2204969196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425045#discussion_r2204979079
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -106,17 +106,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -    url = "https://models.dev/api.json";
> -    sha256 = "sha256-igxQOC+Hz2FnXIW/S4Px9WhRuBhcIQIHO+7U8jHU1TQ=";
> -  };
> -
> -  nativeBuildInputs = [ bun ];
> +  nativeBuildInputs = [
> +    bun
> +    models-dev

Yes, `packages/opencode/src/provider/models-macro.ts` is executed only during the build process, which is why we need to patch it.
