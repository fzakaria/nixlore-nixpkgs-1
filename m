From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: use `models-dev` package instead of fetching from online api
Date: Tue, 15 Jul 2025 10:35:41 +0000
Message-ID: <425045.rc2207111068@nixpkgs.nixlore.dev>
In-Reply-To: <425045.rc2204969196@nixpkgs.nixlore.dev>
References: <425045@nixpkgs.nixlore.dev> <425045.rc2204969196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425045#discussion_r2207111068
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

No, I don’t believe so. I couldn’t find any documentation specifically about `env`. Runtime environment variables are usually added using `makeWrapper` (see https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper). From what I’ve seen, `env.<variable>` is primarily used for `buildPhase` environment variables (e.g., https://nixos.org/manual/nixpkgs/stable/#var-go-CGO_ENABLED).
