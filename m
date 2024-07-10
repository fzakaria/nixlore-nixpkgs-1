From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.pony: fix python3.12 compat, fix flask-mailman, fix flask-security-too
Date: Wed, 10 Jul 2024 21:05:58 +0000
Message-ID: <325181.c2221469246@nixpkgs.nixlore.dev>
In-Reply-To: <325181@nixpkgs.nixlore.dev>
References: <325181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325181#issuecomment-2221469246
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @superherointj thanks for the build and review! I was unable to reproduce your build failure for some reason?

My host may be unreliable. It's the shared community darwin builder. And I'm a bit too locked there to try to sort this out.

I will trust your host then.

Can you just fix `agda-pkg` and `tribler`? Seems straightforward. Example (not exactly):

- `tribler`, fails at `libtorrent-rasterbar`, needs to have at `pkgs/top-level/all-packages.nix`:
  > python = python3Packages.python.withPackages (p: [ p.setuptools ]);
  `libtorrent-rasterbar-2_0_x ` works.
  `libtorrent-rasterbar-1_2_x` errors with: ‘PyUnicode_AS_DATA’ was not declared in this scope (https://termbin.com/bn5n)

I'd prefer zeroing the build failures.
