From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Mon, 15 Sep 2025 23:10:54 +0000
Message-ID: <421125.c3294276425@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3294276425
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m trying to understand the use cases this is supposed to support.

For example, what does it mean that `python3Packages.polars.meta.identifiers.purl` is `pkg:github/pola-rs/polars@py-1.31.0`? The Polars derivation builds Polars from source, makes some changes, and applies some patches. The source being built doesn’t correspond directly to the upstream source.

Suppose that jq did have a pURL. I believe the vulnerable version mentioned here would be `pkg:github/jq/jq@jq-1.7.1`. Once the vulnerability is fixed, the pURL would remain `pkg:github/jq/jq@jq-1.7.1` because nixpkgs applied a patch to fix it, and that doesn’t change the version or tag. Users would get the fixed version when updating (because it’s built at a different path), but it wouldn’t be evident from the pURL.

There are also language ecosystems where dependency information is hidden from Nix. These include Rust (via `fetchCargoVendor`) and Node (via `fetchNpmDeps`), which built vendor directories as FODs. Is not knowing that a package has a vulnerable dependency an issue?

(My primary concern is whether this could increase maintenance version, e.g., due to false positives from packages that are fixed or create a false sense that a package is not vulnerable when one of its FOD-based dependencies is.)
