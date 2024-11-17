From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel_7: 7.4.0 -> 7.4.1
Date: Sun, 17 Nov 2024 11:26:56 +0000
Message-ID: <355723.c2481193147@nixpkgs.nixlore.dev>
In-Reply-To: <355723@nixpkgs.nixlore.dev>
References: <355723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355723#issuecomment-2481193147
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try this patch:
> `nix-hacks-7.patch`
> 
> You can conditionally import it just for `7.x.x` like this:
> 
> ```nix
> # See enableNixHacks argument above.
> ++ lib.optional enableNixHacks (
>   if versionAtLeast version "7" then ./nix-hacks-7.patch else ./nix-hacks.patch
> );
> ```
> 
> I'm not really sure if the `Collections.emptyMap()` hack here have any serious implications, but fcitx5 does build now.
> 
> The problem was that we need to get the recorded inputs via `readMarkerFile` and `markerPath` now, but they're both private. Maybe we could patch `areRepositoryAndMarkerFileConsistent` to make sure it always succeeds, but I'm not sure if it'd have any unwanted side effects.

`Collections.emptyMap()` version applies & compiles for me, I'm too unsure if there any implications.
Since for now it's only one package (within nixpkgs at least) regressions are yet to be discovered.

It feels safer though to use `bazel_6` for `fcitx5-mozc`, created a PR here https://github.com/NixOS/nixpkgs/pull/356590
But also updating the hash in this PR, once one of PRs is merged the other will need to rebase and fix conflicts

For bazel_7&buildBazelPackage see following items to be improved
- investigate whether nix-hacks.patch is still needed and whether current version is good enough
- add some tests under `bazel_7.passthru.tests`
- make sure buildBazelPackage is covered by tests too, ideally ("ofborg build bazel_7" or PR with "bazel_7: ..." title should trigger them)
- in buildBazelPackage use same bazel with hacks for fetchAttrs deps build and for package build, seems odd that currently fetchAttrs uses bazel without enableNixHacks
