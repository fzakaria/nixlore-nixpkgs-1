From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pinocchio: fix strict deps
Date: Mon, 12 Aug 2024 13:05:07 +0000
Message-ID: <334116.c2283933475@nixpkgs.nixlore.dev>
In-Reply-To: <334116@nixpkgs.nixlore.dev>
References: <334116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334116#issuecomment-2283933475
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue comes from `  /nix/store/ags5qrlnil2vmmc06bvxdfm0ks0ys1kl-python3.11-eigenpy-3.7.0-dev/lib/cmake/eigenpy/eigenpyConfig.cmake:146 (FINDPYTHON)`, so maybe we should propagate from there ?

Otherwise I guess we would have to do this on every reverse dep of eigenpy, ie. hpp-fcl, pinocchio, example-robot-data, crocoddyl, and more to come.
