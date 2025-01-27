From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reposilite: add proper plugin support
Date: Mon, 27 Jan 2025 10:19:57 +0000
Message-ID: <373148.rc1930287101@nixpkgs.nixlore.dev>
In-Reply-To: <373148.patch.b32ad5613f29@nixpkgs.nixlore.dev>
References: <373148@nixpkgs.nixlore.dev> <373148.patch.b32ad5613f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373148#discussion_r1930287101
X-GitHub-Login: Scrumplex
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

Can't we just use `"${p.name}.jar"`?
