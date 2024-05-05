From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 05 May 2024 16:45:52 +0000
Message-ID: <290715.rc1590354777@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1590279553@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1590279553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1590354777
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
> @@ -24,54 +21,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    dontFixup = true;
> -    outputHashMode = "recursive";
> -    outputHash = {
> -      x86_64-linux = "sha256-bujlQxP6Lr3qPUDxYXKyb702ZJY/xbuCsu3wVDhcb+8=";
> -      aarch64-linux = "sha256-0kyjjttpXpFVhdza5NAjGrRn++qc/N5/u2dQl7VufLE=";
> -      x86_64-darwin = "sha256-Q37QJt/mhfpSguOlkJGKFTCrIOrpbG3OBwaD/Bg09Us=";
> -      aarch64-darwin = "sha256-wbfjzoGa/6vIlOOVX3bKNQ2uxzph3WSofo3MGXqA6yQ=";
> -    }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");

Ofbrorg is reporting the hashes mismatch:

On aarch64-linux:

```
error: hash mismatch in fixed-output derivation '/nix/store/qq4ncfffg02xdx2laqcx1fclk0vjqxfn-youtube-music-pnpm-6_0-deps.drv':
         specified: sha256-EMIzOzX1QDNDcGRTV189SXiH+lZp0PgAFX5IERBuilI=
            got:    sha256-egfteCl9ThMNz/mlYVFQTfwmIwHIbP1/0V2dhV8BL0E=
```

Later ofborg will report the hash mismatches from other platforms.
