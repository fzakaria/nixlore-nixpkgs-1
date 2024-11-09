From: "wenzlawski" <wenzlawski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zig
Date: Sat, 09 Nov 2024 18:06:47 +0000
Message-ID: <354820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354820
X-GitHub-Login: wenzlawski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. nix shell nixpkgs#zig

### Build log

https://gist.github.com/wenzlawski/9a470ed3485996405790be15c2f9fafd

### Additional context

Also tried master branch with https://github.com/mitchellh/zig-overlay, with same outcome.

On nixpkgs 24.05 it manages to build without problems.

It always used to work. Am at a loss for what could be wrong. Somehow Zig does not find any of the dynamic libraries in the paths its looking in. Not sure where they are supposed to be but they are not where Zig is looking for them.

At one point it succeeded building Zig but then the zig executable was broken, never finding the *.dylibs.

### Notify maintainers

@andrewrk 
@AndersonTorres 
@figsoda 

### Metadata

output of `nix-shell -p nix-info --run "nix-info -m"`

 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `""`
 - nixpkgs: `/Users/mw/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354820
