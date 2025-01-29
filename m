From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reposilite: add proper plugin support
Date: Wed, 29 Jan 2025 14:43:55 +0000
Message-ID: <373148.rc1934021098@nixpkgs.nixlore.dev>
In-Reply-To: <373148.patch.b32ad5613f29@nixpkgs.nixlore.dev>
References: <373148@nixpkgs.nixlore.dev> <373148.patch.b32ad5613f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373148#discussion_r1934021098
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
> @@ -1,11 +1,20 @@
> [...]
> +  plugins ? [ ],
>  }:
> -
> +let
> +  pluginsDir = linkFarm "reposilite-plugins" (
> +    builtins.map (p: {
> +      name = (builtins.parseDrvName p.name).name + ".jar";
> +      path = p;

```suggestion
      path = p.outPath or p;
```
In case the plugin is a derivation
