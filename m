From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trace: warning while doing nix-env -u
Date: Sun, 09 Feb 2025 10:55:11 +0000
Message-ID: <306276.c2646174915@nixpkgs.nixlore.dev>
In-Reply-To: <306276@nixpkgs.nixlore.dev>
References: <306276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306276#issuecomment-2646174915
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my PR helped, at least for the `nix search` case, but yes it didn't entirely solve the problem. (if the `warnOnInstantiate` warnings are still actually printed by `nix-env`, then this issue certainly should be reopened, though.)

the only remaining warnings printed for me are those about CUDA <12 being removed in 25.05, which I hope will be resolved by CUDA <12 being removed some time in the next three months, and a single warning (new since I last checked, I think added in 2b969610d645c8a38865aade14daedbdb824f1cd) that `qt6Packages.stdenv is deprecated. Use stdenv instead.` which I _think_ could actually use `warnOnInstantiate` rather than `warn`? a PR to change that seems sensible, I can probably do so at some point.

if anyone wants to implement a solution that works for non-derivation things like CUDA (e.g. recursively walking an attrset until you find a derivation), they can open a PR for that, imo. I am not going to do that right now.
