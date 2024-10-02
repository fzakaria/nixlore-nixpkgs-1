From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Wed, 02 Oct 2024 09:01:38 +0000
Message-ID: <339197.rc1784080248@nixpkgs.nixlore.dev>
In-Reply-To: <339197.rc1779927407@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.rc1779927407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1784080248
X-GitHub-Login: rollf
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

I think the hash is different because the data on the docker image differs among architectures/systems. Maybe one could have both hashes, depending on the `$system`. That might be something for the future.
