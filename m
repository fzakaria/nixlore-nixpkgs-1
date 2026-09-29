From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Tue, 29 Sep 2026 11:33:24 +0000
Message-ID: <330457.c5889404778@nixpkgs.nixlore.dev>
In-Reply-To: <330457@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#issuecomment-5889404778
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'd really like to see this scenario covered by a test, both demonstrating the vulnerability using regular `fetchgit` commands and failing the build when using signature verification. That's probably a much more complex test than the existing fetchgit tests, but I think it'll be a really valuable demonstration of the attack vector and how this PR protects against it.
> 
> But would this be feasable in nix-only code? If I'm not missing something we'd be talking about spinning up a binary cache in a nixos-test. I'd love to see this demonstrated, but I'm not sure I'd be willing to go to such a length to do so.

Mostly for my own reference: I _think_ this might be possible using the NixOS test driver with `node.pkgsReadOnly = false`. I don't think that's strictly necessary before we can merge this PR, but if we don't have it, I'd like an issue assigned to me to track investigating whether it's possible.
