From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: use `models-dev` package instead of fetching from online api
Date: Tue, 15 Jul 2025 01:56:07 +0000
Message-ID: <425045.rc2206119708@nixpkgs.nixlore.dev>
In-Reply-To: <425045.rc2204969196@nixpkgs.nixlore.dev>
References: <425045@nixpkgs.nixlore.dev> <425045.rc2204969196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425045#discussion_r2206119708
X-GitHub-Login: drupol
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

Ok, do you know if the environment variable that you set is available at runtime ? Because if that's the case, then it's an issue.
