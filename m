From: "scoiatael" <scoiatael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: gg
Date: Wed, 10 Apr 2024 14:28:21 +0000
Message-ID: <299856.c2047709077@nixpkgs.nixlore.dev>
In-Reply-To: <299856@nixpkgs.nixlore.dev>
References: <299856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299856#issuecomment-2047709077
X-GitHub-Login: scoiatael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into similar problem when trying to add build `gg` using [buildRustPackage](https://github.com/scoiatael/dotfiles/blob/master/packages/gg/default.nix).

FWIW I believe problem is in the duplicate `cargo-vendor-dir` (i.e. `/build/cargo-vendor-dir/` is a valid directory, `/build/cargo-vendor-dir/cargo-vendor-dir` is not).

This is caused by paths in cargo config being relative to config itself (https://doc.rust-lang.org/cargo/reference/config.html#config-relative-paths).

Temporary fix is to patch `directory` in `.cargo/config` with an absolute path, but a long-term solution would be to fix https://github.com/NixOS/nixpkgs/blob/7f13fd4e7960fe2cefaba1048ea1885014311635/pkgs/build-support/rust/import-cargo-lock.nix#L234 

---

(Incomplete) solution can be found at https://github.com/scoiatael/dotfiles/blob/master/packages/gg/default.nix - I'm right now stuck at building frontend part, due to problems with rollup missing its native dependencies:

```
Executing npmBuildHook

> gg@0.15.3 build
> vite build

/private/tmp/nix-build-gg-ui-unstable-0.15.3.drv-22/source/node_modules/rollup/dist/native.js:87
                throw new Error(
                      ^

Error: Cannot find module @rollup/rollup-darwin-arm64. npm has a bug related to optional dependencies (https://github.com/npm/cli/issues/4828). Please try `npm i` again after removing both package-lock.json and node_modules directory.
```
which I believe is tracked [here](https://github.com/NixOS/nixpkgs/issues/294183).
