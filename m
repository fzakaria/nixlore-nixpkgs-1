From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Mon, 16 Sep 2024 14:03:08 +0000
Message-ID: <339197.rc1761228702@nixpkgs.nixlore.dev>
In-Reply-To: <339197.rc1746475717@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.rc1746475717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1761228702
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -1,54 +1,102 @@
> [...]
> -
> -let
> -  nextflow =
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: rec {
>    pname = "nextflow";
> -  version = "22.10.6";
> +  version = "24.08.0-edge";

> This version is compatible with Java 21. The current (as of 2024-09-06) nextflow [release](https://github.com/nextflow-io/nextflow/releases/tag/v24.04.4) does not yet support java21, but java19. The latter is not in nixpkgs(-unstable) anymore.

Could you explain that in a comment?
