From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: check for existence of dylib dir before find
Date: Sun, 08 Jun 2025 10:53:45 +0000
Message-ID: <414242.c2953931336@nixpkgs.nixlore.dev>
In-Reply-To: <414242@nixpkgs.nixlore.dev>
References: <414242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414242#issuecomment-2953931336
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think the expansion is the problem.

Scratch that, the expansion is a/the problem.

> The error message complains about /lib/aarch64-osx-ghc-9.10.2 - in the output of vector, I can only find /lib/ghc-9.10.2/lib/aarch64-osx-ghc-9.10.2-4198, though.

This is not about vector's output, but about other propagated dependencies, where the suffix is not a problem.

In any case: A bit of debug logging and grepping leads me to believe that (almost?) all dependencies in `$packageConfDir/*` use `pkgroot`. So adding the check as proposed here would just... render the whole loop useless.

Edit: Adding `grep -r pkgroot $packageConfDir/* | grep dynamic-library-dirs` before the for loop shows the many of them using pkgroot.
