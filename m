From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Fri, 30 May 2025 19:16:20 +0000
Message-ID: <412102.rc2116499869@nixpkgs.nixlore.dev>
In-Reply-To: <412102.patch.ef1077013b86@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev> <412102.patch.ef1077013b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#discussion_r2116499869
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixpkgs-v2.yml b/.github/workflows/manual-nixpkgs-v2.yml
> @@ -38,4 +36,4 @@ jobs:
>            authToken: '${{ secrets.CACHIX_AUTH_TOKEN }}'
>  
>        - name: Building Nixpkgs manual
> -        run: NIX_PATH=nixpkgs=$(pwd)/untrusted nix-build --option restrict-eval true untrusted/ci -A manual-nixpkgs -A manual-nixpkgs-tests

Seems this isn't having an effect on _this_ PR's build.

https://github.com/NixOS/nixpkgs/actions/runs/15326984888/job/43123920179?pr=412102#step:6:46

I assume because this is a `pull_request_target` workflow, so the workflow file used to run CI on _this_ PR is the one without this change.

I guess if we want to test this PR effectively we need to land this change separately or test exclusively in forks?
