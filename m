From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: --frozen -> --offline
Date: Sat, 11 May 2024 14:11:43 +0000
Message-ID: <310632.c2105829136@nixpkgs.nixlore.dev>
In-Reply-To: <310632@nixpkgs.nixlore.dev>
References: <310632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310632#issuecomment-2105829136
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would alleviate the need for many instances of workarounds:

```
pkgs/by-name/bu/bunbun/package.nix:    cargo update --offline
pkgs/by-name/es/esbuild-config/package.nix:    cargo metadata --offline
pkgs/by-name/ru/rustdesk-flutter/package.nix:    # Upstream lock file after running `cargo generate-lockfile --offline` and
pkgs/tools/text/teip/default.nix:    cargo update --offline
pkgs/servers/matrix-conduit/default.nix:    cargo update --offline -p rusqlite
pkgs/tools/misc/bartib/default.nix:    cargo metadata --offline
pkgs/tools/graphics/gifski/default.nix:    cargo metadata --offline
pkgs/applications/display-managers/lemurs/default.nix:  preConfigure = "cargo update --offline";
pkgs/tools/misc/kalker/default.nix:    cargo metadata --offline
pkgs/tools/misc/pouf/default.nix:    cargo update --offline
pkgs/applications/misc/slippy/default.nix:    cargo metadata --offline
pkgs/applications/networking/irc/tiny/default.nix:    cargo metadata --offline
pkgs/applications/networking/sync/celeste/default.nix:    cargo update --offline
pkgs/development/compilers/rust/cargo-auditable.nix:      cargo update --offline
pkgs/development/tools/rust/cargo-local-registry/default.nix:    cargo metadata --offline
pkgs/development/tools/rust/sqlx-cli/default.nix:    cargo metadata --offline > /dev/null
pkgs/development/python-modules/tokenizers/default.nix:    cargo update --offline
pkgs/development/python-modules/quil/default.nix:    cargo metadata --offline
```
