From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Tue, 23 Sep 2025 08:13:16 +0000
Message-ID: <330457.c3322883433@nixpkgs.nixlore.dev>
In-Reply-To: <330457@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#issuecomment-3322883433
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @me-and, thanks for taking the time!

> > Usually hash updates will not be performed by maintainers but by the merge bot. Having the signature verification execute on every build ensures, that the bot updated to a signed release. I also loath verifications that are not run every rebuild but sit in the code as if they were. It should not be possible to build a `fetchGit` derivation with the correct commit/sha256 hash but an invalid signature key.
> 
> I don't think this holds. There are three scenarios I can think of:
> 
>     * `fetchgit` resolves to a derivation that is already realised in your local store.  In that case, no build stage will be performed, and therefore there's no chance to perform any signature checking.
> 
>     * `fetchgit` resolves to a derivation that isn't realised in your local store but is available from a substituter/binary cache. Again, no build will be performed, so there's no chance to check signatures.
> 
>     * `fetchgit` resolves to a derivation that isn't available anywhere.  In that case, Nix will attempt a build which will either complete successfully _and_ with an output that matches the given FOD hash, or it'll fail.  That's the case regardless of where the FOD hash came from, and this build step provides an opportunity to verify the hashes without needing the two-step process this PR uses.
> 
> 
> A single-step approach here is sufficient: if the signatures validate, we can produce the output and validate the FOD hash. If the signatures don't validate, bail out (similar to [`requireFile`](https://nixos.org/manual/nixpkgs/unstable/#requirefile)) so no output gets produced.

I should've clarified the trust scenario further: in this example we do trust the nixpkgs builder/cache infrastructure but assume the update bot compromised. If `fetchgit` used one-pass signature verification, the update bot could therefore provide the hash to any FOD that was already build by the built infrastructure to have it get accepted. It's essentially the same scenario layed out in https://github.com/NixOS/nixpkgs/pull/330457#issuecomment-3239909542 and discussed in the following.

> So the scenario here would be:
> 
>     * I create a malicious repo that can be used to build `trojan` and `tor`, where `trojan` is some benign tool, and `tor` looks like the regular `tor` package but has a malicious backdoor.
> 
>     * I get `pkgs.trojan` added to Nixpkgs, where `pkgs.trojan.src` is a FOD that fetches this repo.
> 
>     * Hydra / other unsuspecting users build `pkgs.trojan`, and therefore to pick up `pkgs.trojan.src`.
> 
>     * I update `pkgs.tor.src` to have the same FOD hash as `pkgs.trojan.src`.  Then when someone attempts to build `pkgs.tor`, it uses the code from the malicious repository that Hydra cached when it built `pkgs.trojan`.

Yes, thanks, thats a way clearer way of phrasing it. 
 
> I think this is a plausible attack vector, but I don't think this PR protects against it: specifying GPG/SSH signatures in the `fetchgit` call wouldn't stop Nix using the cached malicious code from the local store or binary cache if the FOD hash matched.

A two-pass approach would have a seperate _verified_  source non-FOD, which `pkgs.tor` would rely on.
The build graph would probably look something like this:
```
pkgs.trojan.src -> pkgs.trojan

one-pass fetchgit: pkgs.trojan.src -> pkgs.tor
two-pass fetchgit: pkgs.trojan.src -> trojan-src-verified -> pkgs.tor
```
As you don't have the tor signing keys going into `trojan-src-verified`, the two-pass build will fail on any honest builder, while the one-pass would indeed not protect against this attack.

> > A further example would be trying to build your system from scratch, only relying on nixpkgs but not trusting the cache: a one-pass approach would not (re-)verify source signatures, while a two-pass would.
> 
> I don't think this is true: if you build your system from scratch without using a substituter, you'd need to fetch the source code from the upstream repository, so you'd have as much chance to verify the signatures in a one-pass build as you would in a two-pass build.

Because of link rot you can't rebuild nixpkgs without relying on the FODs stored in the cache (because the original sources got lost). However, for using those you wouldn't have to _trust_ the cache as FODs are content-addressed.
In fact, when using a different store dir than `/nix/store` FODs can still be fetched from the cache while non-FODs will be rebuild.
