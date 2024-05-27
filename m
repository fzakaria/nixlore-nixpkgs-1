From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmake create has bug
Date: Mon, 27 May 2024 14:50:13 +0000
Message-ID: <314313.c2133637239@nixpkgs.nixlore.dev>
In-Reply-To: <314313@nixpkgs.nixlore.dev>
References: <314313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314313#issuecomment-2133637239
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even we edit `xmake.lua` after `xmake create`, it still cannot work in NixOS:
```sh
% cat shell.nix
{ pkgs ? import <nixpkgs> { } }:

with pkgs;
mkShell {
  name = "hello";
  buildInputs = [
    xmake
  ];
}
% nix-shell
% xmake create -lc -Phello
create Desktop ...
error: cannot open file: xmake.lua, Not access because it is busy
% cd hello
% vi xmake.lua
% cat xmake.lua
add_rules("mode.debug", "mode.release")

target("hello")
    set_kind("binary")
    add_files("src/*.c")
% xmake build
checking for platform ... linux
checking for architecture ... x86_64
[ 50%]: cache compiling.release src/main.c
[ 75%]: linking.release hello
error: /nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: unrecognised emulation mode: 64
Supported emulations: elf_x86_64 elf32_x86_64 elf_i386 elf_iamcu
```
