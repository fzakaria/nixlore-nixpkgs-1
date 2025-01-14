From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {buildRustCrate, defaultCrateOverrides}: remove
Date: Tue, 14 Jan 2025 21:34:55 +0000
Message-ID: <373744.c2591149952@nixpkgs.nixlore.dev>
In-Reply-To: <373744@nixpkgs.nixlore.dev>
References: <373744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373744#issuecomment-2591149952
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm personally not a fan of this change, at least not without fully understanding the implications. In this form, it'll simply break all crate2nix-packaged projects on the next nixpkgs bump if merged.

Thank you for the feedback, @flokli. Do you think an approach from the opposite direction, bringing `buildRustCrate` and `defaultCrateOverrides` into crate2nix before considering them for removal from nixpkgs, may be more acceptable? If so, I would be willing to work on such a PR and only bring back this one once we have found an acceptable solution.

Regarding the concern of having to bring in `buildRustCrate` into Cargo.nix from a source other than nixpkgs, this is already the norm for most "2nix" projects in the ecosystem, such as [gomod2nix](https://github.com/nix-community/gomod2nix), [cargo2nix](https://github.com/cargo2nix/cargo2nix) or [yarnpnp2nix](https://github.com/madjam002/yarnpnp2nix).
