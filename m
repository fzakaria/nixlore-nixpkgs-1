From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.hkdf: drop
Date: Mon, 29 Jul 2024 11:21:38 +0000
Message-ID: <330769.r2204659264@nixpkgs.nixlore.dev>
In-Reply-To: <330769@nixpkgs.nixlore.dev>
References: <330769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330769#pullrequestreview-2204659264
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An HKDF implementation is probably one of the less concerning cryptography libraries to not be updated for a decade, but I still don’t feel great about this.

`autobahn` only requires it (and `spake2`) optionally for some dead cryptocurrency thing that we should probably drop, but `magic-wormhole` depends on this through `spake2`. It looks like `magic-wormhole` was [removed by Fedora](https://github.com/magic-wormhole/magic-wormhole/pull/468) along with `hkdf` and `spake2` in favour of the Rust version from the same upstream.

I’m going to ask around about this, but it might be better just to drop this if we find the Rust version of Magic Wormhole to be an acceptable replacement.
