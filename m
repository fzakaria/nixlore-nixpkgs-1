From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use pkgconf as our pkg-config implementation
Date: Thu, 20 Mar 2025 21:32:57 +0000
Message-ID: <334195.c2741709320@nixpkgs.nixlore.dev>
In-Reply-To: <334195@nixpkgs.nixlore.dev>
References: <334195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334195#issuecomment-2741709320
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't check the source but I've just tested it with two handwritten pc files and it seems to work.

EDIT: ~My bad, `pkgconf` works, `pkg-config` doesn't.~

EDIT2: It's handled in [libpkgconf/pkg.c#L850](https://gitea.treehouse.systems/ariadne/pkgconf/src/commit/1d37e711cefe83e6b5393b424af4c94da4e7e9d3/libpkgconf/pkg.c#L850)

EDIT3: `pkg-config` handles it too in [pkg.pc#L239](https://gitlab.freedesktop.org/pkg-config/pkg-config/-/blob/master/pkg.c?ref_type=heads#L239), I forgot that we have it patched to ignore cflags for `Requires.private`...
