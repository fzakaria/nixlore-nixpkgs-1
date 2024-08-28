From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: support aarch64-darwin as a hostPlatform
Date: Wed, 28 Aug 2024 00:49:23 +0000
Message-ID: <328712.c2313872856@nixpkgs.nixlore.dev>
In-Reply-To: <328712@nixpkgs.nixlore.dev>
References: <328712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328712#issuecomment-2313872856
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think `lib.platforms.unix` sounds reasonable, so feel free to open another PR for that.

```
nix-repl> :a pkgs.lib 
Added 412 variables.

nix-repl> :a pkgs.lib.platforms 
Added 40 variables.

nix-repl> subtractLists (linux ++ cygwin ++ freebsd ++ darwin) unix                    
[ "x86_64-solaris" "aarch64-netbsd" "armv6l-netbsd" "armv7a-netbsd" "armv7l-netbsd" "i686-netbsd" "m68k-netbsd" "mipsel-netbsd" "powerpc-netbsd" "riscv32-netbsd" "riscv64-netbsd" "x86_64-netbsd" "i686-openbsd" "x86_64-openbsd" "x86_64-redox" ]
```
Looking at https://github.com/NixOS/nixpkgs/pull/328782, I actually think support for the BSDs is a little more involved than I previously thought (I also don't have access to any of these platforms). If someone wants to extend support in the future it probably won't be too difficult.
