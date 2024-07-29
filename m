From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Sourcing setup hook *default hook*` spam in writers/trivial builders
Date: Mon, 29 Jul 2024 09:40:14 +0000
Message-ID: <328229.c2255467143@nixpkgs.nixlore.dev>
In-Reply-To: <328229@nixpkgs.nixlore.dev>
References: <328229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328229#issuecomment-2255467143
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1 on completely disabling these logs without `NIX_DEBUG` ≥ 1, I find them actually useful—even (and especially) for a successful build, it makes it easy to review in `nix log` that hooks are sourced in the correct order, there are no unintended hooks, etc.

I also don’t find them spammy. Yes, they offset the package build logs by a few hundred lines _at worst_ (depending on the number of dependencies), but for any non-trivial package `./configure && make` is _a lot_ more verbose. In addition to that, **these logs are already suppressed for development shells** (where `NIX_LOG_FD` is not set).

I agree that it makes sense to suppress these logs for trivial builders where the set of dependencies is usually predefined.
