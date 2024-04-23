From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression in `tree-sitter-rust-grammar` between `nixos-23.05` and `nixos-23.11`
Date: Tue, 23 Apr 2024 02:59:00 +0000
Message-ID: <306100.c2071318290@nixpkgs.nixlore.dev>
In-Reply-To: <306100@nixpkgs.nixlore.dev>
References: <306100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306100#issuecomment-2071318290
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>For 23.05:
>
>/nix/store/82zk8s70ldhyxhcbb2jf79rixakhg175-python3-3.11.5-env /nix/store/hr26vgsvvbf8fqgjskmsjpr767rj4a2i-tree-sitter-rust-grammar-0.20.8
>For 23.11:
>
>/nix/store/6xa69x6kz9myai93dz0vl5545pmvkvzq-python3-3.11.8-env /nix/store/p7jv4h7ylmx877hkin0mx65kv2fk4s4s-tree-sitter-rust-grammar-0.20.8
>Which suggests that I'm using tree-sitter-rust-grammar version 0.20.8 in both contexts (despite the differences in behavior).

Currently, the `0.20.8` in those paths are referring to the `tree-sitter` version, not to the grammar version.

The `tree-sitter-rust` grammar is different  in those releases:
- 23.05 : https://github.com/tree-sitter/tree-sitter-rust/commit/fbf9e507d09d8b3c0bb9dfc4d46c31039a47dc4a ([ref](https://github.com/NixOS/nixpkgs/blob/release-23.05/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-rust.json#L3))
- 23.11 : https://github.com/tree-sitter/tree-sitter-rust/commit/48e053397b587de97790b055a1097b7c8a4ef846 ([ref](https://github.com/NixOS/nixpkgs/blob/release-23.11/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-rust.json#L3))

I think we can fix the name of the grammars to be more explicit. If you're willing to open a PR, I can review it :)
