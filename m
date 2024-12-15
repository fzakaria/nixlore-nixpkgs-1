From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sun, 15 Dec 2024 14:44:23 +0000
Message-ID: <303849.c2543900160@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2543900160
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this and changed the division of labor between top-level/default.nix and top-level/stage.nix a bit compared to my previous approach. The code is much cleaner now and also less likely to break when new package sets are added. Yes, we still use localSystem / crossSystem in stage.nix, we have to. But it's actually reduced after the refactors at the end, a step in the right direction I guess.

All the new tests still pass, so all the related issues about composition of those package sets are still solved.

Since @Ericson2314 doesn't seem to have the bandwidth to look at this, maybe somebody else from @NixOS/stdenv can help out reviewing this?
