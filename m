From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sat, 21 Dec 2024 17:12:12 +0000
Message-ID: <303849.c2558177131@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2558177131
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Eval worked locally before, but now has an infinite recursion.
> 
> This only happens on darwin and seems to be related to pkgsLLVM.

This is also discussed in https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1894653309.

For now, I am not running the broken test for darwin, until the infinite recursion is fixed.

> My only idea here is to make this an optional test-suite to be run manually.

Did that. Tests can now be run manually with `nix-build pkgs/test/top-level/stage.nix`, but won't be run in CI / eval.

Eval passes again.
