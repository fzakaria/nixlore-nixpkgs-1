From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: remove stdenv fully
Date: Thu, 20 Mar 2025 06:42:50 +0000
Message-ID: <391178.c2739362405@nixpkgs.nixlore.dev>
In-Reply-To: <391178@nixpkgs.nixlore.dev>
References: <391178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391178#issuecomment-2739362405
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this looks extremely straightforward. Splicing seems to be implemented such that it just re-crawls the package tree from the root in order to generate the spliced set, completely without regard for any sort of subscoping, so the fact that `pkgs.qt6Packages.stdenv` is accessible means that it ends up accessible as `pkgsCross.x86_64-freebsd.qt6Packages.stdenv`. Then, `generateSplicesForMkScope` works by simply crawling the spliced root package sets, so when you say `generateSplicesForMkScope "qt6Packages"` it grabs you something that has the stdenv attribute, even though it was not part of the call to `mkScopeWithSplicing'`.

So... the fix is somewhat nontrivial. We can either do something radical in `generateSplicesForMkScope` which attempts to filter out things that aren't in the original, somehow, or we can do that filter on the result of it.
