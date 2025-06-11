From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: 3.3.21-unstable-2025-03-04 -> 3.3.24
Date: Wed, 11 Jun 2025 07:29:36 +0000
Message-ID: <415448.rc2139414675@nixpkgs.nixlore.dev>
In-Reply-To: <415448.patch.37b94e7967c3@nixpkgs.nixlore.dev>
References: <415448@nixpkgs.nixlore.dev> <415448.patch.37b94e7967c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415448#discussion_r2139414675
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flaresolverr/package.nix b/pkgs/by-name/fl/flaresolverr/package.nix
> @@ -32,13 +35,13 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "FlareSolverr";
>      repo = "FlareSolverr";
> -    rev = "ce5369dd413cd71a81ce38a5ccd379f6c9352e23";
> -    hash = "sha256-cZ/YT4H2OU5l3AosROnkoyT5qrva5lxKshQMS626f2E=";
> +    rev = "v${version}";
> +    inherit hash;

Embrace finalAttrs pattern.

```suggestion
    tag = "v${finalAttrs.version}";
    hash = "sha256-BIV5+yLTgVQJtxi/F9FwtZ4pYcE2vGHmEgwigMtqwD8=";
```
