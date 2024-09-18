From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hspec-discover-2.7.10
Date: Wed, 18 Sep 2024 03:52:28 +0000
Message-ID: <340320.c2357438916@nixpkgs.nixlore.dev>
In-Reply-To: <340320@nixpkgs.nixlore.dev>
References: <340320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340320#issuecomment-2357438916
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I vaguely remember seeing this issue in the past. The best solution here is to avoid running `hspec` with ghcjs. Which means avoid running check phase /testsuite of `hspec-discover-2.7.10 (checkPhase)`.
This could be done by `dontCheck` override in flake.nix, or better do it here?

https://github.com/NixOS/nixpkgs/blob/6a4de5f83d386e33ea3d219b58660b3e9381f728/pkgs/development/haskell-modules/configuration-ghcjs-8.x.nix#L120
