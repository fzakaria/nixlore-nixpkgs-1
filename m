From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 07 Jul 2024 12:07:57 +0000
Message-ID: <272380.r2161845471@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#pullrequestreview-2161845471
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`update-deps.nix` looks really good now.

Do you think you could add tests and documentation specifically for contributors who want to work on the implementation?
For example a `README.md` in `build-support/gradle` could help contributors get started more easily and tests can help them make sure they're not breaking anything.

Testing fetchers can be difficult because of their network behavior. A NixOS VM test can be of help there, allowing full control, but it's also possible to test against real repositories, with [`invalidateFetcherByDrvHash`](https://nixos.org/manual/nixpkgs/unstable/#tester-invalidateFetcherByDrvHash) to make sure you're actually fetching whenever the implementation changes, instead of relying on "cached" results in your store.
