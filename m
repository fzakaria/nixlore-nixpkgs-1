From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: 1.12.8 -> 1.12.10
Date: Thu, 15 May 2025 14:59:59 +0000
Message-ID: <406834.rc2091399470@nixpkgs.nixlore.dev>
In-Reply-To: <406834.patch.09f2af8d4294@nixpkgs.nixlore.dev>
References: <406834@nixpkgs.nixlore.dev> <406834.patch.09f2af8d4294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406834#discussion_r2091399470
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freeplane/package.nix b/pkgs/by-name/fr/freeplane/package.nix
> @@ -37,10 +37,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>    patches = [
> -    # Plugin update to support Gradle 8.13; remove when included in a release.
> +    # freeplane is using the wrong repository for a plugin
> +    # remove when https://github.com/freeplane/freeplane/pull/2453 is merged and released
>      (fetchpatch {
> -      url = "https://github.com/freeplane/freeplane/commit/e58958783ef6f85ab00bf270c1f897093c4d7006.patch";
> -      hash = "sha256-oQF/GbItl2ZEVlTKzojqk9xTWl8CVP7V3yig/py71hk=";
> +      url = "https://github.com/freeplane/freeplane/commit/973c49b7a73622e434bb86c8caea15383201b58a.patch";

Hmm I don't think you should take advantage of github's feature to pretend commits in your repository are part of the upstream repo. That's misleading.
```suggestion
      url = "https://github.com/amadejkastelic/freeplane/commit/973c49b7a73622e434bb86c8caea15383201b58a.patch";
```
