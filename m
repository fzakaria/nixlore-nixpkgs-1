From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: refactor new sdk pattern; switch to apple-sdk_15; 7.1.4 -> 7.1.5
Date: Fri, 01 Nov 2024 09:25:35 +0000
Message-ID: <352621.rc1825625372@nixpkgs.nixlore.dev>
In-Reply-To: <352621.rc1825262491@nixpkgs.nixlore.dev>
References: <352621@nixpkgs.nixlore.dev> <352621.rc1825262491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352621#discussion_r1825625372
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yabai/package.nix b/pkgs/by-name/ya/yabai/package.nix
> @@ -56,38 +53,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        --replace-fail "clang" "${stdenv.cc.targetPrefix}clang"
> -      '';
> +  postPatch = # bash
> +    ''
> +      # aarch64 code is compiled on all targets, which causes our Apple SDK headers to error out.
> +      # Since multilib doesn't work on darwin i dont know of a better way of handling this.
> +      substituteInPlace makefile \
> +      --replace-fail "-arch arm64e" "" \

Use macOS CommandLineTools to build:
```
$ file src/osax/loader
src/osax/loader: Mach-O 64-bit arm64e (caps: PAC00) executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|PIE>
$ file src/osax/payload
src/osax/payload: Mach-O 64-bit arm64e (caps: PAC00) dynamically linked shared library, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|NO_REEXPORTED_DYLIBS>
$ ./src/osax/loader 
could not retrieve task port for pid: 47162
```
Use nix unwrapped clang to build:
```
$ file ./src/osax/loader
./src/osax/loader: Mach-O 64-bit arm64e 00) executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|PIE>
$ file ./src/osax/payload
./src/osax/payload: Mach-O 64-bit arm64e 00) dynamically linked shared library, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|NO_REEXPORTED_DYLIBS>
$ ./src/osax/loader 
Segmentation fault: 11
$ lldb ./src/osax/loader 
(lldb) target create "./src/osax/loader"
Current executable set to '/tmp/yabai/source/src/osax/loader' (arm64e).
(lldb) run 
Process 52946 launched: '/tmp/yabai/source/src/osax/loader' (arm64e)
Process 52946 stopped
* thread #1, queue = 'com.apple.main-thread', stop reason = EXC_BAD_ACCESS (code=1, address=0x200001fe3d05c0)
    frame #0: 0x0000000196189020 libobjc.A.dylib`objc_msgSend + 32
libobjc.A.dylib`objc_msgSend:
->  0x196189020 <+32>: ldr    x10, [x16, #0x10]
    0x196189024 <+36>: lsr    x11, x10, #48
    0x196189028 <+40>: and    x10, x10, #0xffffffffffff
    0x19618902c <+44>: and    w12, w1, w11
Target 0: (loader) stopped.
```
