From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate packaging Rust crates separately
Date: Wed, 18 Sep 2024 10:11:07 +0000
Message-ID: <333702.c2358059541@nixpkgs.nixlore.dev>
In-Reply-To: <333702@nixpkgs.nixlore.dev>
References: <333702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333702#issuecomment-2358059541
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we have to do the narrowing at Nix evaluation time without access to the `src`.

Isn't that something [dynamic derivations] are meant to address?  As far as I understand, that would let us process `src` *as a build step* to emit the actual derivation building the package.

I'm not very in-tune with nix-interpreter development, but checking [the relevant issues] it seems to be actively happening: the last necessary change is written but blocked on the resolution of another bug which it exposed.

[dynamic derivations]: https://github.com/NixOS/rfcs/blob/master/rfcs/0092-plan-dynamism.md
[the relevant issues]: https://github.com/NixOS/nix/issues/6316

(sorry for the repost, split it from the threat I tagged as off-topic)
