From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Mon, 22 Sep 2025 21:32:46 +0000
Message-ID: <330457.c3321560952@nixpkgs.nixlore.dev>
In-Reply-To: <330457@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#issuecomment-3321560952
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picking up a comment I missed in the scrollback:

> For an example of how an attack abusing signing with a one-pass approach would work, let's say I wanted to substitute `pkgs.tor` by a malicious version and it was protected by a signature as shown in the tests. I could then create a repository, containing the modified tor src, alongside an unrelated program. I would then add the unrelated program as a package to nixpkgs (it might be sufficient to get the pr built by hydra, not sure how caching works here), adding the source code to the nix cache (without any keys being checked). As a final step, I could then create a pr 'updating' tor to a new version and substituting the hash by the modified source-code's hash. It would look like the developers keys are being checked, but in effect they never are because a package with the same hash already exists in cache.

So the scenario here would be:

- I create a malicious repo that can be used to build `trojan` and `tor`, where `trojan` is some benign tool, and `tor` looks like the regular `tor` package but has a malicious backdoor.
- I get `pkgs.trojan` added to Nixpkgs, where `pkgs.trojan.src` is a FOD that fetches this repo.
- Hydra / other unsuspecting users build `pkgs.trojan`, and therefore to pick up `pkgs.trojan.src`.
- I update `pkgs.tor.src` to have the same FOD hash as `pkgs.trojan.src`.  Then when someone attempts to build `pkgs.tor`, it uses the code from the malicious repository that Hydra cached when it built `pkgs.trojan`.

I think this is a plausible attack vector, but I don't think this PR protects against it: specifying GPG/SSH signatures in the `fetchgit` call wouldn't stop Nix using the cached malicious code from the local store or binary cache if the FOD hash matched.

> A further example would be trying to build your system from scratch, only relying on nixpkgs but not trusting the cache: a one-pass approach would not (re-)verify source signatures, while a two-pass would.

I don't think this is true: if you build your system from scratch without using a substituter, you'd need to fetch the source code from the upstream repository, so you'd have as much chance to verify the signatures in a one-pass build as you would in a two-pass build.
