From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 15:14:36 +0000
Message-ID: <406825.rc2091428750@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090371630@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090371630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2091428750
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -58,11 +58,13 @@ jobs:
>              --arg chunkSize 10000
>            # If it uses too much memory, slightly decrease chunkSize
>  
> +          nix-store --export "$(readlink result)" | gzip -n -9 > eval.nar.gz
> +

We want to keep the definition of the evaluations congruent between the jobs that actually do them and the job that checks them, so we pass around the result of the evaluations as store paths so that Nix can uphold that property for us.

This won’t work with JSON files because as soon as the eval results come out of the builder, Nix will latch onto them and mark those paths (so, `stdenv`, Nix, `jq`, etc.) as dependencies of the results.

When we go to import those onto the other machines, Nix will complain that it doesn’t have access to the dependencies.

To work around this, we obfuscate the outpaths so that the reference scanner doesn’t catch them, which lets us pass the results as store paths between machines without a giant closure coming along with it.
