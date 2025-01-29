From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reposilite: add proper plugin support
Date: Wed, 29 Jan 2025 14:45:21 +0000
Message-ID: <373148.rc1934023705@nixpkgs.nixlore.dev>
In-Reply-To: <373148.rc1930287101@nixpkgs.nixlore.dev>
References: <373148@nixpkgs.nixlore.dev> <373148.rc1930287101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373148#discussion_r1934023705
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
> @@ -1,11 +1,20 @@
> [...]
> +  makeWrapper,
> +  plugins ? [ ],
>  }:
> -
> +let
> +  pluginsDir = linkFarm "reposilite-plugins" (
> +    builtins.map (p: {
> +      name = (builtins.parseDrvName p.name).name + ".jar";

Using `p.name` directly technically allow for multiple plugins of the same version, which I'm not sure Reposilite supports or people have reason to use. Using the equivalent of `pname` can help prevent any path conflicts in these cases and raise an error, so I'd say it has some purpose
