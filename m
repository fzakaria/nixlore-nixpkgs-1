From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: improve lpeg patch for darwin
Date: Sat, 26 Oct 2024 15:21:43 +0000
Message-ID: <351423.rc1817869205@nixpkgs.nixlore.dev>
In-Reply-To: <351423.rc1817859372@nixpkgs.nixlore.dev>
References: <351423@nixpkgs.nixlore.dev> <351423.rc1817859372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351423#discussion_r1817869205
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
> @@ -1,70 +1,101 @@
> [...]
> +      if stdenv.hostPlatform.isDarwin then
> +        let
> +          luaLibDir = "$out/lib/lua/${lib.versions.majorMinor luapkgs.lua.luaversion}";
> +        in
> +        (luapkgs.lpeg.overrideAttrs (oa: {
> +          preConfigure = ''
> +            # neovim wants clang .dylib
> +            sed -i makefile -e "s/CC = gcc/CC = clang/"

This is the recursive diff between derivation A obtained with:
```nix
preConfigure = ''
  sed -i makefile -e "s/CC = gcc/CC = clang/"
  sed -i makefile -e "s/-bundle/-dynamiclib/"
  sed -i makefile -e "s/lpeg.so/lpeg.dylib/"
  sed -i makefile -e '/^linux:$/ {N; d;}'
'';
```
and derivation B obtained with:
```nix
preConfigure = ''
  substituteInPlace Makefile \
    --replace-fail "CC = gcc" "CC = clang" \
    --replace-fail "-bundle" "-dynamiclib" \
    --replace-fail "lpeg.so" "lpeg.dylib"
'';
```
```
❮ diff -r /nix/store/xidrlc8ni9jmxaw95bvfr8rjh3ylc7p5-luajit2.1-lpeg-1.1.0-1 /nix/store/vsn8wlr6i6zgy7h41gb567xm0n187fzg-luajit2.1-lpeg-1.1.0-1
Binary files /nix/store/xidrlc8ni9jmxaw95bvfr8rjh3ylc7p5-luajit2.1-lpeg-1.1.0-1/lib/lua/5.1/lpeg.dylib and /nix/store/vsn8wlr6i6zgy7h41gb567xm0n187fzg-luajit2.1-lpeg-1.1.0-1/lib/lua/5.1/lpeg.dylib differ
diff '--color=auto' -r /nix/store/xidrlc8ni9jmxaw95bvfr8rjh3ylc7p5-luajit2.1-lpeg-1.1.0-1/nix-support/propagated-build-inputs /nix/store/vsn8wlr6i6zgy7h41gb567xm0n187fzg-luajit2.1-lpeg-1.1.0-1/nix-support/propagated-build-inputs
1c1
< /nix/store/m8nihfxqggb2zgvvd7nd7rmd8rb3y52h-luajit-2.1.1713773202 
\ No newline at end of file
---
> /nix/store/3y1m37q82iaqkbr02rp15a1ynxdrfvnw-luajit-2.1.1713773202 
\ No newline at end of file
```
