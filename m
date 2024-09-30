From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Mon, 30 Sep 2024 05:25:48 +0000
Message-ID: <339197.rc1780454356@nixpkgs.nixlore.dev>
In-Reply-To: <339197.rc1779927407@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.rc1779927407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1780454356
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextflow.nix b/nixos/tests/nextflow.nix
> @@ -0,0 +1,60 @@
> +import ./make-test-python.nix (
> +  { pkgs, ... }:
> +  let
> +    bash = pkgs.dockerTools.pullImage {
> +      imageName = "quay.io/nextflow/bash";
> +      imageDigest = "sha256:bea0e244b7c5367b2b0de687e7d28f692013aa18970941c7dd184450125163ac";
> +      sha256 = "161s9f24njjx87qrwq0c9nmnwvyc6iblcxka7hirw78lm7i9x4w5";

> Currently openjdk doesn't build for me in cross, so I don't think we'll be getting around to running the tests (or the application itself) in cross any time soon anyway. I don't have a big stake in this but I would recommend indeed just disabling the tests for cross.

We are not talking about cross compilation from x86_64-linux to aarch64-linux, but rather native building of the NixOS test derivation on aarch64-linux. `openjdk` builds fine on aarch64-linux according to [`hydra-check`](https://github.com/nix-community/hydra-check).
