From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to override arguments of rustPlatform.fetchCargoVendor
Date: Mon, 09 Jun 2025 21:57:06 +0000
Message-ID: <415397.c2957128162@nixpkgs.nixlore.dev>
In-Reply-To: <415397@nixpkgs.nixlore.dev>
References: <415397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415397#issuecomment-2957128162
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aside from making `cargoHash` and other vendor-related arguments overridable, we could also override `cargoDeps`.

Yes. That's what this issue focuses on, and that would make it at least possible to update the Cargo vendor hash.

---

### Overridability list

Here's how I picture everything currently: (below layers can't affect above layers)

1. Arguments to original package definition updated by `override` if defined using `pkgs.callPackage`
2. Arguments to `rustPlatform.buildRustPackage` set in the original package definition.
3. Arguments to `stdenv.mkDerivation` by `rustPlatform.buildRustPackage`. Includes the creation of `cargoDeps` from `cargoHash` etc.
4. Arguments to `stdenv.mkDerivation` updated by `overrideAttrs`
5. Arguments to `builtins.derivation` set by `stdenv.mkDerivation` logic
6. Arguments to `builtins.derivation` updated by `overrideDerivation`
7. `builtins.derivation`

Integrating 2 and 4 can be done in the package definition easily by [using `finalAttrs`](https://github.com/NixOS/nixpkgs/issues/315337), and the integration of layers 3 and 4 is what `buildRustPackage` needs to implement itself.

Perhaps a visualization like the above could be paraphrased into the Nixpkgs manual? Oh and this all reminds me about [infuse.nix](https://codeberg.org/amjoseph/infuse.nix) :)
