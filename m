From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Fri, 30 May 2025 19:38:04 +0000
Message-ID: <412102.rc2116526219@nixpkgs.nixlore.dev>
In-Reply-To: <412102.rc2116499869@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev> <412102.rc2116499869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#discussion_r2116526219
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixpkgs-v2.yml b/.github/workflows/manual-nixpkgs-v2.yml
> @@ -38,4 +36,4 @@ jobs:
>            authToken: '${{ secrets.CACHIX_AUTH_TOKEN }}'
>  
>        - name: Building Nixpkgs manual
> -        run: NIX_PATH=nixpkgs=$(pwd)/untrusted nix-build --option restrict-eval true untrusted/ci -A manual-nixpkgs -A manual-nixpkgs-tests

Have a look in the checks list, you will see **two** "Build nixpkgs manual" jobs. The one that is failing is triggered by the `pull_request_target` event, so it fails with the error I mentioned earlier. For that reason I removed the restrict-eval.

The other one is passing now. This is triggered on the `pull_request` event, so uses this branch. So that change here works.
