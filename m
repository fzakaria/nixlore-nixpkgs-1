From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-pecl: fix strictDeps
Date: Wed, 04 Dec 2024 21:57:41 +0000
Message-ID: <361855.c2518643951@nixpkgs.nixlore.dev>
In-Reply-To: <361855@nixpkgs.nixlore.dev>
References: <361855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361855#issuecomment-2518643951
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The addition of PHP for `phpize` in `autoreconfPhase` sounds reasonable. Maybe it would be possible to use unwrapped PHP (to reduce the number of packages needed for cross builds) but that can always be done later.

The addition of `strictDeps` is a BC break that can affect any `buildPecl`-dependent package but it should probably be fine. Would be still nice to try nixpkgs-review or some other way to build all reverse dependencies.
