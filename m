From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rustowl
Date: Mon, 24 Feb 2025 17:34:06 +0000
Message-ID: <383059.c2679186675@nixpkgs.nixlore.dev>
In-Reply-To: <383059@nixpkgs.nixlore.dev>
References: <383059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383059#issuecomment-2679186675
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried [packaging it](https://github.com/mrcjkb/nixpkgs/blob/mj/push-ymxwuzktrkro/pkgs/by-name/ru/rustowl/package.nix) and am getting errors related to `rustc_driver`.

From the [rustowl cargo project readme](https://github.com/cordx56/rustowl/tree/main/rustowl#readme):

> Building RustOwl requires a specific nightly version of `rustc`.

And in the [installation instructions](https://github.com/cordx56/rustowl/blob/main/README.md#install-rustowl):

> `rustup run nightly-2025-02-22 cargo install rustowl --locked`

So I don't think setting `RUSTC_BOOTSTRAP = true` is enough.
And it looks like as long as `requires a specific nightly version` holds,
I don't think maintaining a nixpkgs package will be feasible.

I will attempt a flake that uses [fenix](https://github.com/nix-community/fenix) later today.

> I'm assuming the plugins just bundle a prebuilt binary with them, which may or may not work without autopatchelf-ing it.

This isn't the case for the Neovim pugin, and the [VSCode extension](https://marketplace.visualstudio.com/items?itemName=cordx56.rustowl-vscode) currently says: 

> Before using RustOwl VSCode, you need to install RustOwl. For detail, refer the [document](https://github.com/cordx56/rustowl/blob/main/README.md).

I'd suggest packaging the editor plugins separately for now. I guess those could be done with `sparseCheckout`s, to avoid including all of the sources.
