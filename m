From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Sun, 22 Sep 2024 10:53:09 +0000
Message-ID: <339197.rc1770521644@nixpkgs.nixlore.dev>
In-Reply-To: <339197.patch.f481bad1e7ca@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.patch.f481bad1e7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1770521644
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -1,54 +1,96 @@
> [...]
> +  nixosTests,
>  }:
> -
> -let
> -  nextflow =
> -stdenv.mkDerivation rec {
> +# https://github.com/NixOS/nixpkgs/pull/339197#pullrequestreview-2306770311
> +stdenv.mkDerivation (finalAttrs: rec {

The whole point of using `finalAttrs` is that you won't have to use a `rec`. See:

https://nix.dev/guides/best-practices#recursive-attribute-set-rec

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
