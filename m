From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sat, 21 Feb 2026 12:20:45 +0000
Message-ID: <376299.rc2836138230@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.2820f8b92d58@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.2820f8b92d58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2836138230
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -22,59 +22,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +  bunDeps = bun.fetchDeps {
> +    inherit (finalAttrs)
> +      pname
> +      version
> +      src
> +      bunWorkspaces
> +      ;
> +    hash = "sha256-HGoeaGrrWYIuaI9yEQJNadCUmmsgFYiQW56ginUa1Bk=";

This change will probably break `opencode-desktop` since it inherits node_modules from `opencode` and depends on more than just `./packages/opencode`. However, I'm currently not a fan of how `opencode` and `opencode-desktop` are two separate packages but depend so heavily on each other (both need to be updated at the same time).
