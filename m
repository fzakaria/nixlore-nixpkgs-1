From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: add support for compiling to wasm32-unknown-unknown
Date: Sat, 15 Jun 2024 11:26:28 +0000
Message-ID: <319153.c2169360712@nixpkgs.nixlore.dev>
In-Reply-To: <319153@nixpkgs.nixlore.dev>
References: <319153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319153#issuecomment-2169360712
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems it does have staticLibrary, but it doesn't match isStatic. I'll look into this,
```
nix-repl> (import <nixpkgs> { crossSystem.config = "riscv32-unknown-none-elf"; }).stdenv.hostPlatform.extensions.staticLibrary
".a"
nix-repl> (import <nixpkgs> { crossSystem.config = "riscv32-unknown-none-elf"; }).stdenv.hostPlatform.extensions.library
error:
       … while evaluating the attribute 'stdenv.hostPlatform.extensions.library'
         at /nix/store/dydg48djlykksz8cxq0xjplyxpa9pvf4-source/lib/systems/default.nix:132:9:
          131|           else                         ".a";
          132|         library =
             |         ^
          133|           /**/ if final.isStatic then final.extensions.staticLibrary

       … while evaluating the attribute 'extensions.sharedLibrary'
         at /nix/store/dydg48djlykksz8cxq0xjplyxpa9pvf4-source/lib/systems/default.nix:123:7:
          122|       else null;
          123|       extensions = optionalAttrs final.hasSharedLibraries {
             |       ^
          124|         sharedLibrary =

       error: attribute 'sharedLibrary' missing
       at /nix/store/dydg48djlykksz8cxq0xjplyxpa9pvf4-source/lib/systems/default.nix:134:39:
          133|           /**/ if final.isStatic then final.extensions.staticLibrary
          134|           else                        final.extensions.sharedLibrary;
             |                                       ^
          135|         executable =
```
