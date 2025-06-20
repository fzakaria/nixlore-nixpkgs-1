From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.examples: Split glibc powerpc64 back into 2 ABI options
Date: Fri, 20 Jun 2025 17:08:58 +0000
Message-ID: <418443.c2992294654@nixpkgs.nixlore.dev>
In-Reply-To: <418443@nixpkgs.nixlore.dev>
References: <418443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418443#issuecomment-2992294654
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, I think full NixOS would require ELFv2, since we use static musl in load‐bearing components like setuid wrappers?

AFAICT, a static ELFv2 musl wrapper for an ELFv1 glibc binary seems to work fine:
```
puna@HC ~> /nix/store/kiy6z5sdlc71chcnp46swzyj2vi27q5h-security-wrapper-sudo-powerpc64-unknown-linux-musl/bin/security-wrapper 
sudo: /nix/store/8gl2ixq55dzr30w6rcbh1snk1c252wij-sudo-powerpc64-unknown-linux-gnuabielfv1-1.9.16p2/bin/sudo must be owned by uid 0 and have the setuid bit set
puna@HC ~ [1]> file /nix/store/kiy6z5sdlc71chcnp46swzyj2vi27q5h-security-wrapper-sudo-powerpc64-unknown-linux-musl/bin/security-wrapper
/nix/store/kiy6z5sdlc71chcnp46swzyj2vi27q5h-security-wrapper-sudo-powerpc64-unknown-linux-musl/bin/security-wrapper: ELF 64-bit MSB executable, 64-bit PowerPC or cisco 7500, OpenPOWER ELF V2 ABI, version 1 (SYSV), statically linked, with debug_info, not stripped
puna@HC ~> file /nix/store/8gl2ixq55dzr30w6rcbh1snk1c252wij-sudo-powerpc64-unknown-linux-gnuabielfv1-1.9.16p2/bin/sudo
/nix/store/8gl2ixq55dzr30w6rcbh1snk1c252wij-sudo-powerpc64-unknown-linux-gnuabielfv1-1.9.16p2/bin/sudo: ELF 64-bit MSB executable, 64-bit PowerPC or cisco 7500, Power ELF V1 ABI, version 1 (SYSV), dynamically linked, interpreter /nix/store/9qzl96v65k491szpkvp4g58idjjhm6qw-glibc-powerpc64-unknown-linux-gnuabielfv1-2.40-66/lib/ld64.so.1, for GNU/Linux 3.10.0, not stripped
```
(The instructions for testing the security wrapper stuff [here](https://github.com/NixOS/nixpkgs/blob/9ba04bda9249d5d5e5238303c9755de5a49a79c5/nixos/modules/security/wrappers/wrapper.nix#L8-L9) don't seem to work anymore as-is, btw)

  Magical incantation that worked for me (after applying some fix so ncurses is happy):```
  ↪ nix-build -E '
    with import ./. {
      crossSystem = "powerpc64-unknown-linux-gnuabielfv1";
    };
  
    let
      # Copied from nixos/modules/security/wrappers/default.nix
      unsecvars = lib.overrideDerivation (pkgs.srcOnly pkgs.glibc) (
        { name, ... }:
        {
          name = "${name}-unsecvars";
          installPhase = \'\'
            mkdir $out
            cp sysdeps/generic/unsecvars.h $out
          \'\';
        }
      );
    in
    pkgs.pkgsStatic.callPackage ./nixos/modules/security/wrappers/wrapper.nix {
      sourceProg = "${lib.getExe pkgs.sudo}";
      debug = true;
      inherit unsecvars;
    }'
  ```
