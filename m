From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-test: Add PLAYWRIGHT_BROWSERS_PATH to build environment
Date: Fri, 27 Dec 2024 08:59:26 +0000
Message-ID: <368391.c2563480026@nixpkgs.nixlore.dev>
In-Reply-To: <368391@nixpkgs.nixlore.dev>
References: <368391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368391#issuecomment-2563480026
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we still need ` --set-default PLAYWRIGHT_BROWSERS_PATH "${playwright-core.passthru.browsers}"` in makeWrapper?

Yes, it's still useful, as that creates a `praywright` command that will run with the correct value from any environment. The `setupHook` can only apply to things that use the package as a dependency (which includes nix-shell and nix-shell shebangs).

> Also the python library needs the same changes.

OK, added.
