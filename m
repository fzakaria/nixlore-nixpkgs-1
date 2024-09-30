From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Mon, 30 Sep 2024 07:11:39 +0000
Message-ID: <339197.rc1780551152@nixpkgs.nixlore.dev>
In-Reply-To: <339197.rc1779927407@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.rc1779927407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1780551152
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

> I would disable the test within the `nextflow`-derivation itself (i.e. `passthru.tests.default = if host platform ...`), right?

That would make ofborg avoid building that derivation when it looks up `nextflow.passthru.tests`, but still your commit `nixos/nextflow` will make at least Hydra try to build that test on aarch64-linux. You can use the `handleTestOn` function that is used in `all-tests.nix`.
