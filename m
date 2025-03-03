From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Mon, 03 Mar 2025 23:20:43 +0000
Message-ID: <380683.c2695789636@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2695789636
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry. I started working on this the other day, but then Life Happened and I never got back to it.

So far, what I have locally is a new `tests.stdenv.hooks.no-broken-symlinks.supported` attrset, containing just the subset of those tests that aren't broken on the current system. Will that work okay, or does it need to be a full derivation like [`tests.cc-wrapper.supported`](https://github.com/NixOS/nixpkgs/blob/6e15303353a1a3977447c6c26a9b9c8cadab13d5/pkgs/test/default.nix#L62-L73)?

One thing I'm still not clear on from the documentation (which might just mean I don't know what docs I should be looking at) is whether there's any particular structure to `tests` that any of the tooling is expecting. I'm currently leaving all the individual tests available under `tests.stdenv.hooks.no-broken-symlinks` in an attempt to maintain backwards compatibility, but could that actually cause problems instead since not all those tests are runnable? Also, while `tests.stdenv.hooks` is marked with `recurseIntoAttrs`, `[…].no-broken-symlinks` isn't. Should the `supported` attrset be flagged that way? Everything else under `[…].hooks` is a single derivation, so I don't really have anything to compare against.
