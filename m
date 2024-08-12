From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pinocchio: fix strict deps
Date: Mon, 12 Aug 2024 14:24:26 +0000
Message-ID: <334116.c2284129579@nixpkgs.nixlore.dev>
In-Reply-To: <334116@nixpkgs.nixlore.dev>
References: <334116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334116#issuecomment-2284129579
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue comes from ` /nix/store/ags5qrlnil2vmmc06bvxdfm0ks0ys1kl-python3.11-eigenpy-3.7.0-dev/lib/cmake/eigenpy/eigenpyConfig.cmake:146 (FINDPYTHON)`, so maybe we should propagate from there ?
> 
> Otherwise I guess we would have to do this on every reverse dep of eigenpy, ie. hpp-fcl, pinocchio, example-robot-data, crocoddyl, and more to come.

crocoddyle and hpp-fcl were fixed in https://github.com/NixOS/nixpkgs/pull/324545 i forgot to add pinocchio changes in that commit.

i can either leave pinocchio broken, use this change ~or disable strict deps~ (will not have access to my build machine to test for 24 hours). FWIW cmake strict deps was broken (pulled programs from buildInputs rather than nativeBuildInputs) which is now fixed in staging-next https://github.com/NixOS/nixpkgs/pull/318226 which is why python3Packages.pinocchio is now broken.
