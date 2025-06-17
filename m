From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Tue, 17 Jun 2025 08:05:12 +0000
Message-ID: <407434.c2979352513@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#issuecomment-2979352513
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the FOD hashes. There is of course the risk of breaking FODs if deno changes its dependency fetching and storing behavior in a breaking manner. if whe where to implement a custom fetcher that wouldnt really reduce the risk by much and cost a lot of effort. This implementation used denos native fetching, letting deno produce its desired output by deno itself. We clean up that data as much as possible to reduce the potential breaking surface and influence of impurities. I hope this mechanism will proove itself as stable. Any objections to this approach?

Yes, I’m afraid I object and think this probably shouldn’t have been merged, in that case. It’s more important for FODs to be stable than other derivations, because existing FODs in the store that match the hash will be silently reused even if the implementation later breaks the hashes. That can cause silent reproducibility issues that can persist indefinitely, especially since cache.nixos.org will mean that even the vast majority of external users won’t notice such an issue if it’s due to a use in Nixpkgs.

Why do you say that a custom fetcher doesn’t reduce the risk significantly? It is usually relatively simple to write one given a reasonable lock file format (`yarn-berry` being an exception that complicates things by deliberately omitting hashes from lock files, but I doubt Deno does that). [`fetchCargoVendor`](https://github.com/NixOS/nixpkgs/blob/1c7fae8777680283b6e0ced4a4172e53ec80217e/pkgs/build-support/rust/fetch-cargo-vendor-util.py) is a good example here: the FOD consumes the lock file and produces the simplest possible output of just a bare tree of downloaded packages (not even unpacking tarballs downloaded from crates.io), so that we have no reason to break the output in the future. That can then be processed in the actual build into the form that Cargo expects, so that we never need to break FOD hashes because of changes in Cargo. (The FOD itself is simpler than it appears there, since the same script handles both stages.)

Deno’s ability to use NPM packages might complicate this approach, but note that we do already have a [deterministic NPM fetcher](https://github.com/NixOS/nixpkgs/tree/6b8142c957bcf70003febfa7f1a6767a3a255423/pkgs/build-support/node/fetch-npm-deps) in the tree whose logic could be reused for that. There’s a reason we keep end up writing these :)

It may be that a filtering approach is sufficient here, but past experience with other package managers in Nixpkgs makes me wary. The worst case is having to choose between undetectable mass breakage and keeping around an insecure EOL version of a language runtime forever. When Rust broke years of accumulated FOD hashes in a single release, we were thankfully able to switch over the implementation so that users at least got FOD mismatches, but that’s not always possible. 300 lines of script is a pretty small cost in comparison to that – especially since the implementation here is that long already.

What does the output format of the FOD used here look like? If it’s sufficiently simple to derive from the lock file, then hopefully we will be able to maintain the format even if Deno changes. But the risk of updates to Deno causing changes in the output that we don’t even notice is real, and something we need to have proactive tests against if we’re going to use its dependency fetching logic in the implementation.

(None of this means I don’t appreciate @aMOPel’s work on this and hope that we can ensure it works in a reliable manner, of course! Just a process failure here – we should probably explicitly write down expectations for FOD fetchers.)
