From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Tue, 23 Sep 2025 09:13:00 +0000
Message-ID: <330457.c3323081685@nixpkgs.nixlore.dev>
In-Reply-To: <330457@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#issuecomment-3323081685
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So the scenario here would be:
> >
> > * I create a malicious repo that can be used to build `trojan` and `tor`, where `trojan` is some benign tool, and `tor` looks like the regular `tor` package but has a malicious backdoor.
> >
> > * I get `pkgs.trojan` added to Nixpkgs, where `pkgs.trojan.src` is a FOD that fetches this repo.
> >
> > * Hydra / other unsuspecting users build `pkgs.trojan`, and therefore to pick up `pkgs.trojan.src`.
> >
> > * I update `pkgs.tor.src` to have the same FOD hash as `pkgs.trojan.src`.  Then when someone attempts to build `pkgs.tor`, it uses the code from the malicious repository that Hydra cached when it built `pkgs.trojan`.
> >
>
> Yes, thanks, thats a way clearer way of phrasing it.
>
> > I think this is a plausible attack vector, but I don't think this PR protects against it: specifying GPG/SSH signatures in the `fetchgit` call wouldn't stop Nix using the cached malicious code from the local store or binary cache if the FOD hash matched.
>
> A two-pass approach would have a seperate _verified_ source non-FOD, which `pkgs.tor` would rely on. The build graph would probably look something like this:
>
> ```
> pkgs.trojan.src -> pkgs.trojan
> 
> one-pass fetchgit: pkgs.trojan.src -> pkgs.tor
> two-pass fetchgit: pkgs.trojan.src -> trojan-src-verified -> pkgs.tor
> ```
>
> As you don't have the tor signing keys going into `trojan-src-verified`, the two-pass build will fail on any honest builder, while the one-pass would indeed not protect against this attack.

Ah, I'd managed to miss that the derivation that has the signatures verified _isn't_ a FOD. That makes more sense now, thank you!

I'd really like to see this scenario covered by a test, both demonstrating the vulnerability using regular `fetchgit` commands and failing the build when using signature verification.  That's probably a much more complex test than the existing fetchgit tests, but  I think it'll be a really valuable demonstration of the attack vector and how this PR protects against it.

I also wonder if there's some sensible way to make it more obvious that `fetchgit { verifyTags = true; hash = <value>; ... }` _isn't_ a fixed output derivation.  I think it's likely to be very surprising that `fetchgit` and its siblings go from always producing FODs to only sometimes producing FODs. I think that's where my confusion came from: I'm so used to that pattern generating a FOD that it hadn't occurred to me that it's doing something different here.

I expect the way to do that would be to make a new function, so a call would look something like this:
```
fetchgitchecksigs {
  verifyTags = true;
  keys = ...;
  src = fetchgit { # Or fetchFromGitHub or whatever
    url = ...;
    hash = ...;
    leaveDotGit = true;
  };
}
```
I'm not desperately sold on the idea, or even sure it'd work at all, but that structure or something like it does at least make it more obvious that the signature-verified derivation isn't a FOD, it just depends on one.

> > > A further example would be trying to build your system from scratch, only relying on nixpkgs but not trusting the cache: a one-pass approach would not (re-)verify source signatures, while a two-pass would.
> >
> >
> > I don't think this is true: if you build your system from scratch without using a substituter, you'd need to fetch the source code from the upstream repository, so you'd have as much chance to verify the signatures in a one-pass build as you would in a two-pass build.
>
> Because of link rot you can't rebuild nixpkgs without relying on the FODs stored in the cache (because the original sources got lost). However, for using those you wouldn't have to _trust_ the cache as FODs are content-addressed. In fact, when using a different store dir than `/nix/store` FODs can still be fetched from the cache while non-FODs will be rebuild.

Right, I see. I'm not sure this is a model that's currently supported by Nix: I don't think you can use a cache for FODs while forcing anything that's not a FOD to be compiled locally.

I'm also not a fan of the assertion that "you can't rebuild nixpkgs without relying on the FODs stored in the cache".  That's probably true if you consider the entirety of nixpkgs, but the solution to that IMO is fixing the linkrot, not relying on the binary cache, and I very much hope and expect that maintained packages have such problems fixed fairly rapidly.  Fundamentally, the binary cache exists to speed up using Nixpkgs, and I'm not comfortable relying on it as a source code backup system.

I've no problem with adding code here that would help resolve this concern, but I don't think it can be a motivator for bringing in these changes until and unless there's a mechanism for people to use a cache only for FODs.
