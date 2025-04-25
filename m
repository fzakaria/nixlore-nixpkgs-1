From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] werf: fix version string
Date: Fri, 25 Apr 2025 09:17:42 +0000
Message-ID: <401443.rc2059875942@nixpkgs.nixlore.dev>
In-Reply-To: <401443.rc2058671989@nixpkgs.nixlore.dev>
References: <401443@nixpkgs.nixlore.dev> <401443.rc2058671989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401443#discussion_r2059875942
X-GitHub-Login: azahi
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

I don't think that makes sense in here. The changelog is only accessible via GitHub releases on a specific tag. If a user overrides a version to something custom this link won't be useful anyway.
