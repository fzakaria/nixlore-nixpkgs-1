From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-pijul: init
Date: Wed, 30 Jul 2025 13:27:19 +0000
Message-ID: <405600.c3136357391@nixpkgs.nixlore.dev>
In-Reply-To: <405600@nixpkgs.nixlore.dev>
References: <405600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405600#issuecomment-3136357391
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd be really good too have tests for this.
See `fetchgit` in `pkgs/test/default.nix`, which is responsible for `nix build -A tests.fetchgit`.
See also [`testers.invalidateFetcherByDrvHash`](https://nixos.org/manual/nixpkgs/unstable/#tester-invalidateFetcherByDrvHash) to avoid quietly not testing anything new.
EDIT: whoops, this doesn't include the fetcher function, so this is not a blocker. Still an issue, because we do seem to have that fetcher function. Usually the fetcher function calls the prefetch script.
