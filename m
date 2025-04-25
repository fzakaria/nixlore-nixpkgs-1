From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] werf: fix version string
Date: Fri, 25 Apr 2025 10:17:04 +0000
Message-ID: <401443.rc2059969875@nixpkgs.nixlore.dev>
In-Reply-To: <401443.rc2058671989@nixpkgs.nixlore.dev>
References: <401443@nixpkgs.nixlore.dev> <401443.rc2058671989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401443#discussion_r2059969875
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/werf/package.nix b/pkgs/by-name/we/werf/package.nix
> @@ -103,7 +103,7 @@ buildGoModule (finalAttrs: {
>        Buildah.
>      '';
>      homepage = "https://werf.io";
> -    changelog = "https://github.com/werf/werf/releases/tag/${finalAttrs.src.rev}";
> +    changelog = "https://github.com/werf/werf/releases/tag/${finalAttrs.src.tag}";

I think in most cases it makes sense to use `finalAttrs.version` here (which is also what most other packages do, afaik) because you would usually override the version to a different (either newer or older) release. In that case I would expect meta.changelog to be updated accordingly. If for whatever reason you really need to change the version to something completely different, you can just override meta.changelog as well. If we use finalAttrs.src.tag here, the url could either be outdated or could fail to evaluate if src doesn't have a tag.
