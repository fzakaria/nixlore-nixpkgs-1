From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dioxus-cli: new project uses wrong version of wasm-bindgen
Date: Fri, 26 Dec 2025 21:30:27 +0000
Message-ID: <365271.c3693386938@nixpkgs.nixlore.dev>
In-Reply-To: <365271@nixpkgs.nixlore.dev>
References: <365271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365271#issuecomment-3693386938
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that won't actually help.

There are two places wasm-bindgen is included, both these must match or you will get errors:

1. When building the rust crate. Cargo will include wasm-bindgen. By default this is included in dixous:

    https://github.com/DioxusLabs/dioxus/blob/99240ef0006ab150ed4211de09b66d3d3163663a/Cargo.toml#L253

    You might be able to override this, as per the [above post](https://github.com/NixOS/nixpkgs/issues/365271#issuecomment-3664296113).

2. During build, dx needs to run wasm-bindgen, and this must be the same version.

    Because we build dixous with buildFeatures "no-download", it will try to find wasm-bindgen-cli in your path. This is at runtime for the dx command, but the build time.

    https://github.com/NixOS/nixpkgs/blob/b4007afc73b307f382e449452f16fb76c51ea82d/pkgs/by-name/di/dioxus-cli/package.nix#L26-L28

    (For some reason I also set `export NO_DOWNLOADS=1` but I think only one of the other is required)
