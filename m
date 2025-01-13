From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.postgresql-libpq: fix build
Date: Mon, 13 Jan 2025 19:24:01 +0000
Message-ID: <373322.c2588004377@nixpkgs.nixlore.dev>
In-Reply-To: <373322@nixpkgs.nixlore.dev>
References: <373322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373322#issuecomment-2588004377
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not quite correct, the way they changed it is that the `use-pkg-config` flag is still attached to `postgresql-libpq`, but now it dispatches between two dependency packages, `postgresql-libpq-configure` and `postgresql-libpq-pkgconfig`, for the library dependency (both just try to detect the library without declaring the dependency which I think is a terrible solution). I think what we should do is:

1. Set `-fuse-pkg-config` on `postgresql-libpq` (as we used to). To match that we need to pass `postgresql-libpq-pkgconfig` instead of `postgresql-libpq-configure`. For more convenience, we could make this flag the default in `cabal2nix`.
2. Add `libpq` as a `libraryPkgconfigDependency` for `postgresql-libpq-pkgconfig`.
