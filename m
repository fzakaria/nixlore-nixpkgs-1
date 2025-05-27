From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server-fhs: Can't build on darwin
Date: Tue, 27 May 2025 09:16:22 +0000
Message-ID: <408666.c2911794154@nixpkgs.nixlore.dev>
In-Reply-To: <408666@nixpkgs.nixlore.dev>
References: <408666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408666#issuecomment-2911794154
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late response, had a busy time.

> From what I understand, you are asking me to build copilot-language-server-fhs on my machine using your flake repository. This is fine if it works. But if it doesn't, another way to experiment with building different versions of copilot-language-server-fhs on my machine would be for you to fork nixpkgs, make some changes you want me to test, and give me read access to your fork.

I indeed have a `nixpkgs` repo for PRs, but this defeats the purpose of having a flake. My reason for using a flake is just so we have the same base we are building against, i.e., using the lock file in my repository. I didn't want to introduce another reason for a mismatch between our systems.
If you are using a flake based configuration, you can include my packages from my flake, like you would include a nixpkgs of mine, so I guess there is not much difference? Correct me if I am wrong here.

> > Running nix build github:arunoruto/flake#copilot-language-server-fhs -L --accept-flake-config should work now
>
> ```
> $ nix build github:arunoruto/flake#copilot-language-server-fhs -L --accept-flake-config
> error:
>        … while calling the 'derivationStrict' builtin
>          at <nix/derivation-internal.nix>:37:12:
>            36|
>            37|   strict = derivationStrict drvAttrs;
>              |            ^
>            38|
> 
>        … while evaluating derivation 'copilot-language-server'
>          whose name attribute is located at /nix/store/x9wnkly3k1gkq580m90jjn32q9f05q2v-source/pkgs/stdenv/generic/make-derivation.nix:439:13
> 
>        … while evaluating attribute 'buildCommand' of derivation 'copilot-language-server'
>          at /nix/store/x9wnkly3k1gkq580m90jjn32q9f05q2v-source/pkgs/build-support/trivial-builders/default.nix:80:17:
>            79|         enableParallelBuilding = true;
>            80|         inherit buildCommand name;
>              |                 ^
>            81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
> 
>        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
> 
>        error: Package ‘glibc-nolibgcc-2.40-66’ in /nix/store/x9wnkly3k1gkq580m90jjn32q9f05q2v-source/pkgs/development/libraries/glibc/default.nix:217 is not available on the requested hostPlatform:
>          hostPlatform.config = "arm64-apple-darwin"
>          package.meta.platforms = [
>            "aarch64-linux"
>            "armv5tel-linux"
>            "armv6l-linux"
>            "armv7a-linux"
>            "armv7l-linux"
>            "i686-linux"
>            "loongarch64-linux"
>            "m68k-linux"
>            "microblaze-linux"
>            "microblazeel-linux"
>            "mips-linux"
>            "mips64-linux"
>            "mips64el-linux"
>            "mipsel-linux"
>            "powerpc64-linux"
>            "powerpc64le-linux"
>            "riscv32-linux"
>            "riscv64-linux"
>            "s390-linux"
>            "s390x-linux"
>            "x86_64-linux"
>          ]
>          package.meta.badPlatforms = [ ]
>        , refusing to evaluate.
> 
>        a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
>           for a single invocation of the nix tools.
> 
>             $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
> 
>           Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
>                 then pass `--impure` in order to allow use of environment variables.
> 
>        b) For `nixos-rebuild` you can set
>          { nixpkgs.config.allowUnsupportedSystem = true; }
>        in configuration.nix to override this.
> 
>        c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
>          { allowUnsupportedSystem = true; }
>        to ~/.config/nixpkgs/config.nix.
> ```
>
> If I turn `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM` on, I get:
>
> ```
> $ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix build github:arunoruto/flake#copilot-language-server-fhs -L --accept-flake-config --impure
> libsepol> Running phase: unpackPhase
> libsepol> unpacking source archive /nix/store/jzg4r9bs47hrhlap8mdf29vd7qmm49w6-libsepol-3.8.1.tar.gz
> libsepol> source root is libsepol-3.8.1
> libsepol> setting SOURCE_DATE_EPOCH to timestamp 1741201146 of file "libsepol-3.8.1/utils/sepol_validate_transition.c"
> libsepol> Running phase: patchPhase
> libsepol> Running phase: updateAutotoolsGnuConfigScriptsPhase
> libsepol> Running phase: configurePhase
> libsepol> no configure script, doing nothing
> libsepol> Running phase: buildPhase
> libsepol> build flags: -j12 SHELL=/nix/store/5mblgwjbmax2k1gksk5mpzak54m2k7z0-bash-5.2p37/bin/bash PREFIX=\$\(out\) BINDIR=\$\(bin\)/bin INCDIR=\$\(dev\)/include/sepol INCLUDEDIR=\$\(dev\)/include MAN3DIR=\$\(man\)/share/man/man3 MAN8DIR=\$\(man\)/share/man/man8 SHLIBDIR=\$\(out\)/lib
> libsepol> make -C src
> error: builder for '/nix/store/69qkp5xnc482p5lav7869iay13cp13fs-container-init.drv' failed with exit code 1
> error: 1 dependencies of derivation '/nix/store/mnsvciirjyl9jhzdhddqwmsj64why8qi-copilot-language-server-bwrap.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/3yg5722n66wf6n2n25fxvz50sis8pzr0-copilot-language-server.drv' failed to build
> ```
Now to the output message: I am really not sure what is happening with `arm64-apple-darwin` and why it differs from the usual `aarch64-darwin`. Do you have any other packages which use the `stdenvNoCC` or fhs versions of packages. Maybe they can give us a clue on how to package it properly for apple silicon.
Maybe we need to include such a host in this part of the `package.nix` https://github.com/NixOS/nixpkgs/blob/8569d931b6385db2848a178b555786e208fe144e/pkgs/by-name/co/copilot-language-server/package.nix#L10-L27
