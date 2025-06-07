From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: check for existence of dylib dir before find
Date: Sat, 07 Jun 2025 11:58:21 +0000
Message-ID: <414242.c2952402157@nixpkgs.nixlore.dev>
In-Reply-To: <414242@nixpkgs.nixlore.dev>
References: <414242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414242#issuecomment-2952402157
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this will just hide the underlying issue. I have no idea what's really going on, but here's what I found out:
- The `${pkgroot}` seems to be a GHC thing, not some failed nix expression.
- The error message complains about `/lib/aarch64-osx-ghc-9.10.2` - in the output of `vector`, I can only find `/lib/ghc-9.10.2/lib/aarch64-osx-ghc-9.10.2-4198`, though. The difference is in the suffix `-4198`.

So, I would say that some path generation goes wrong somewhere and the "directory does not exist" error should not just be silenced.
