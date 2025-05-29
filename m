From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Thu, 29 May 2025 18:33:46 +0000
Message-ID: <412102.rc2114528139@nixpkgs.nixlore.dev>
In-Reply-To: <412102.rc2114514795@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev> <412102.rc2114514795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#discussion_r2114528139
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

If we don't remove the restrict-eval, then.. nix can't fetch the pinned tarball. I guess that's what the restricted thing is about, not being able to do any network, not even for this fixed output derivation. At least the error went away after I removed it.

So.. my question would rather be: Why did we restrict eval - what was the reason for that? Would there be any problem in removing it?
