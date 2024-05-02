From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells-environment: allow int and float in environment variables
Date: Thu, 02 May 2024 22:28:10 +0000
Message-ID: <276818.c2091852476@nixpkgs.nixlore.dev>
In-Reply-To: <276818@nixpkgs.nixlore.dev>
References: <276818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276818#issuecomment-2091852476
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a fan of automatic coercions (we avoid them in `env` attribute of `mkDerivation` too) but I guess for `int`s the only downside is increased complexity.

We should not stringify floats, though, because it is lossy in Nix and can be pretty confusing https://github.com/NixOS/nix/issues/5733#issuecomment-1529002378

Also, looks like https://github.com/NixOS/nixpkgs/commit/579f230b0a0e00427c038a8b5948aff5ee082f3b does not support path in lists.
