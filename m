From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-pgrx
Date: Sun, 16 Jun 2024 12:22:52 +0000
Message-ID: <320131.c2171498972@nixpkgs.nixlore.dev>
In-Reply-To: <320131@nixpkgs.nixlore.dev>
References: <320131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320131#issuecomment-2171498972
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have been caused by an upgrade of rustc to 1.78 (from 1.77.2). I'll see if it can be patched in pgvecto.rs (or pgrx if that's the case).

```
nixpkgs on nixos-24.05
❯ nix repl
Welcome to Nix 2.18.2. Type :? for help.

nix-repl> :l .
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
Added 21484 variables.

nix-repl> pkgs.rustPlatform.rust.rustc.version
"1.77.2"

nix-repl> pkgs.rustc.version
"1.77.2"
```

```
nixpkgs on nixos-unstable
❯ nix repl
Welcome to Nix 2.18.2. Type :? for help.

nix-repl> :l .
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
Added 21680 variables.

nix-repl> pkgs.rustPlatform.rust.rustc.version
"1.78.0"

nix-repl> pkgs.rustc.version
"1.78.0"
```
