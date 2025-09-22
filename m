From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Mon, 22 Sep 2025 21:08:46 +0000
Message-ID: <330457.r3255069055@nixpkgs.nixlore.dev>
In-Reply-To: <330457@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#pullrequestreview-3255069055
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A big stack of small change requests, but I want to revisit one of the key assumptions for this approach.

From https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1871014666:

> Usually hash updates will not be performed by maintainers but by the merge bot. Having the signature verification execute on every build ensures, that the bot updated to a signed release. I also loath verifications that are not run every rebuild but sit in the code as if they were. It should not be possible to build a `fetchGit` derivation with the correct commit/sha256 hash but an invalid signature key.

I don't think this holds. There are three scenarios I can think of:

- `fetchgit` resolves to a derivation that is already realised in your local store.  In that case, no build stage will be performed, and therefore there's no chance to perform any signature checking.
- `fetchgit` resolves to a derivation that isn't realised in your local store but is available from a substituter/binary cache. Again, no build will be performed, so there's no chance to check signatures.
- `fetchgit` resolves to a derivation that isn't available anywhere.  In that case, Nix will attempt a build which will either complete successfully _and_ with an output that matches the given FOD hash, or it'll fail.  That's the case regardless of where the FOD hash came from, and this build step provides an opportunity to verify the hashes without needing the two-step process this PR uses.

A single-step approach here is sufficient: if the signatures validate, we can produce the output and validate the FOD hash.  If the signatures don't validate, bail out (similar to [`requireFile`](https://nixos.org/manual/nixpkgs/unstable/#requirefile)) so no output gets produced.

**Edit to add**: the approach I'd suggest is to not have a two-stage derivation, but to perform the signature checking in `NIX_PREFETCH_GIT_CHECKOUT_HOOK`.  If the signatures validate, great, carry on and finish the build. If the signatures don't validate, error out in the hook, which will cause the entire fetch to fail.
