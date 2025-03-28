From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.{nix_2_28,nix_2_26}: switch simplified meson build
Date: Fri, 28 Mar 2025 13:44:18 +0000
Message-ID: <393509.c2761410788@nixpkgs.nixlore.dev>
In-Reply-To: <393509@nixpkgs.nixlore.dev>
References: <393509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393509#issuecomment-2761410788
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should be otherwise also support to implement https://github.com/NixOS/rfcs/blob/master/rfcs/0134-nix-store-layer.md with just a monolithic build using multiple outputs.

That would need multiple `bin` outputs and multiple `lib` outputs, which is not going to fly &ndash; neither with Nixpkgs/stdenv logic, nor Nix itself, considering
- trouble we've coercing arbitrary derivation outputs into a single package attrset (especially without a proper function to do this)
- `nix-env` and `nix profile` not implementing package attrsets as in https://github.com/NixOS/nix/issues/6507

Funnily that is a very RFC 134-flavored layering problem, where the CLI overreaches two layers deep instead of just using the language, one layer deep.
