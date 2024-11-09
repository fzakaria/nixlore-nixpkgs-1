From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: drop build-time dependency on GHC
Date: Sat, 09 Nov 2024 17:56:06 +0000
Message-ID: <354538.c2466331629@nixpkgs.nixlore.dev>
In-Reply-To: <354538@nixpkgs.nixlore.dev>
References: <354538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354538#issuecomment-2466331629
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Makes total sense. If we ever come around to doing something like #353490, then the separate `.sh` file would be checked that way.
> 
> It is probably also feasible to add `passthru.tests` for this. I was considering whether `writeShellApplication` should maybe have a flag (for in nixpkgs use) that moves the `checkPhase` to `passthru.tests`.

That would make it possible to check all setup hooks, too, because it avoids the bootstrap-problem. But, we have a few more shell scripts in the repo that are not connected to nix code, imho. So the CI check should be able to work on more files.
