From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] foundationdb: make operational on nixos
Date: Tue, 08 Apr 2025 21:02:12 +0000
Message-ID: <379091.c2787655342@nixpkgs.nixlore.dev>
In-Reply-To: <379091@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091#issuecomment-2787655342
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using https://github.com/PaulGrandperrin/nix-systems/blob/main/packages/foundationdb-bin/package.nix for a few months, and it works very well.

I use it both for launching the service and compiling+linking client code.

Even if the source package is eventually fixed, it can still make sense to have a binary version, just like we have `firefox` and `firefox-bin`.

The only annoying thing is that my current code is a little bit weird because it first builds two packages that mirrors the `client` and `server` deb packages they are built from, and then merge them both to create a package similar to the one already in nixpkgs, so that it's compatible with the module system code.
