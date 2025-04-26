From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adding package `slimjet`
Date: Sat, 26 Apr 2025 20:27:08 +0000
Message-ID: <402060.c2832596432@nixpkgs.nixlore.dev>
In-Reply-To: <402060@nixpkgs.nixlore.dev>
References: <402060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402060#issuecomment-2832596432
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should not add unmaintained browsers.

This has been said before, but there is a couple aspects to this:
Package requests are deprecated. They incentivized people to add software too few people actually cared about. Package requests also resulted in package maintainers not actually familiar with the packages they maintain. This is problematic for quality assurance (both testing, and considering impact of potential vulnerabilities). The package request linked here sat stale for almost three years. The project is an unmaintained fork of an unmaintained upstream. It is proprietary and thus also not covered by CI. The eval is broken (libqt5pas has been renamed to libsForQt5.libqtpas), meaning not even the basic quality assurance expected from a potential maintainer has been met.

This all ignores the biggest issue, already pointed out by @TomaSajt : adding a package that is basically vulnerable at day 1 is unacceptable. Doubly so if it runs in a hostile environment, such as a browser commonly does. Many chromium and firefox forks have been dropped due to lack of maintenance already. We should not start adding unmaintained stuff. This becomes especially important if the package itself is based on binary repackaging, as cherry-picking patches from mainline chromium into slimjet becomes basically impossible.

With both security and continued maintenance being a concern, i will close this PR (and the package request - we don't accept those anymore, for good reason. We just didn't get around to closing the old ones).
