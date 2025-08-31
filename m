From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Sun, 31 Aug 2025 08:20:03 +0000
Message-ID: <330457.c3239909542@nixpkgs.nixlore.dev>
In-Reply-To: <330457@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#issuecomment-3239909542
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to pick this up again:

> As of [my last comment](https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1870360099), it still seems unclear whether the 2-pass approach is needed.
>
> I think things would be a lot clearer with an actual threat model to address. As I mentioned, the model in your BSc. thesis isn't the model of `pkgs.fetchgit`.

It is essentially needed to ensure that the verification was ever run.

For an example of how an attack abusing signing with a one-pass approach would work, let's say I wanted to substitute `pkgs.tor` by a malicious version and it was protected by a signature as shown in the tests.
I could then create a repository, containing the modified tor src, alongside an unrelated program.
I would then add the unrelated program as a package to nixpkgs (it might be sufficient to get the pr built by hydra, not sure how caching works here), adding the source code to the nix cache (without any keys being checked).
As a final step, I could then create a pr 'updating' tor to a new version and substituting the hash by the modified source-code's hash. It would look like the developers keys are being checked, but in effect they never are because a package with the same hash already exists in cache.

A further example would be trying to build your system from scratch, only relying on nixpkgs but not trusting the cache: a one-pass approach would not (re-)verify source signatures, while a two-pass would.

I hope this explains my thinking a little better? Essentially, I see two passes as the only way to reliably tie the package to it's developer without having the nix-cache interfere.
