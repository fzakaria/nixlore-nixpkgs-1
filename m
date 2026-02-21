From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sat, 21 Feb 2026 12:22:47 +0000
Message-ID: <376299.rc2836139566@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2836138230@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2836138230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2836139566
X-GitHub-Login: eveeifyeve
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

The only thing that is breaking is opencode dependency out of this.
I will probably look into a separate hook for the bun deps for desktop still dependent on src and version from opencode. However probably best in a separate issue to separate the dependent of opencode version src and stuff and make it separate.
