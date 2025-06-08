From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: check for existence of dylib dir before find
Date: Sun, 08 Jun 2025 11:51:54 +0000
Message-ID: <414242.c2953995447@nixpkgs.nixlore.dev>
In-Reply-To: <414242@nixpkgs.nixlore.dev>
References: <414242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414242#issuecomment-2953995447
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then I get output like this:

This output collapses all those with `pkgroot` into a single line. But `pkgroot` could resolve to a different path for different dependencies - and thus you could get a lot more row returned here. It seems to me, that those rows returned are all bootstrap packages provided by GHC, though. So maybe that's not the case.

> Maybe this is indeed useless for a reason I don't understand?

The more likely explanation is, that it's indeed *useful* for a reason that *I* don't understand ;)

Your "useful" rows clearly show that it certainly does something.

> Would it make sense to just resolve`${pkgroot}` by finding the real path of `$packageConfDir/*`? As I understand it some packages are emitting `${pkgroot}` instead of the correct absolute path, and just skipping them could still cause problems since they might have a `dylib`.

This sounds sensible to me in principle. Although I don't know whether `pkgroot` is used by any non-bootstrap packages. If that's not the case, then maybe it's not necessary (?). Not sure.
