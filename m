From: "arathunku" <arathunku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 06:42:29 +0000
Message-ID: <368726.c2564231083@nixpkgs.nixlore.dev>
In-Reply-To: <368726@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#issuecomment-2564231083
X-GitHub-Login: arathunku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:wave: for ghostty package, I'm getting a build error both on master and this PR, by any chance @getchoo have you run into it while making changes here? If not - that's alright, I'll probably open a seperate issue about it. I already raised this issue on Discord too but no success. In theory, it should be working without any problem. 


build log (x86_64-linux)

```
ghostty> Using versionCheckHook
ghostty> Running phase: unpackPhase
ghostty> unpacking source archive /nix/store/glwxh7ircyd1hzksxpz8yw3a0ch41ym3-source
ghostty> source root is source
ghostty> Running phase: patchPhase
ghostty> Running phase: updateAutotoolsGnuConfigScriptsPhase
ghostty> Running phase: configurePhase
ghostty> no configure script, doing nothing
ghostty> Running phase: buildPhase
ghostty> zig build flags: -Dcpu=baseline -Doptimize=ReleaseFast --color off --system /nix/store/p9p2056gs8cqqiwsnrpdvhk12rbd40si-ghostty-cache-1.0.0 -Dversion-string=1.0.0 -Dapp-runtime=gtk -Dfont-backend=fontconfig_freetype -Dgtk-adwaita=true -Drenderer=opengl -fsys=glslang --search-prefix /nix/store/4nag25dah73pdnz3pb6nii9ly2fwvshc-glslang-15.0.0
ghostty> buildPhase completed in 1 minutes 41 seconds
ghostty> Running phase: glibPreInstallPhase
ghostty> Running phase: glibPreInstallPhase
ghostty> Running phase: glibPreInstallPhase
ghostty> Running phase: installPhase
ghostty> zig install flags: -Dcpu=baseline -Doptimize=ReleaseFast --color off --system /nix/store/p9p2056gs8cqqiwsnrpdvhk12rbd40si-ghostty-cache-1.0.0 -Dversion-string=1.0.0 -Dapp-runtime=gtk -Dfont-backend=fontconfig_freetype -Dgtk-adwaita=true -Drenderer=opengl -fsys=glslang --search-prefix /nix/store/4nag25dah73pdnz3pb6nii9ly2fwvshc-glslang-15.0.0 --prefix /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0
ghostty> Moving /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0/share/terminfo to /nix/store/w9xypqw2r23sranky2gglh3rrnpqpif5-ghostty-1.0.0-terminfo/share/terminfo
ghostty> Running phase: glibPreFixupPhase
ghostty> Running phase: glibPreFixupPhase
ghostty> Running phase: glibPreFixupPhase
ghostty> Running phase: gappsWrapperArgsHook
ghostty> Running phase: dropIconThemeCache
ghostty> Running phase: dropIconThemeCache
ghostty> Running phase: dropIconThemeCache
ghostty> Running phase: fixupPhase
ghostty> Moving /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0/share/man to /nix/store/zahslrs9r7i377jhblxdrz42d83jnxa9-ghostty-1.0.0-man/share/man
ghostty> Wrapping program '/nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0/bin/ghostty'
ghostty> shrinking RPATHs of ELF executables and libraries in /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0
ghostty> shrinking /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0/bin/ghostty
ghostty> shrinking /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0/bin/.ghostty-wrapped
ghostty> checking for references to /tmp/nix-shell-3025988-0/nix-build-ghostty-1.0.0.drv-0/ in /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0...
ghostty> patching script interpreter paths in /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0
ghostty> stripping (with command strip and flags -S -p) in  /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0/bin
ghostty> shrinking RPATHs of ELF executables and libraries in /nix/store/zahslrs9r7i377jhblxdrz42d83jnxa9-ghostty-1.0.0-man
ghostty> checking for references to /tmp/nix-shell-3025988-0/nix-build-ghostty-1.0.0.drv-0/ in /nix/store/zahslrs9r7i377jhblxdrz42d83jnxa9-ghostty-1.0.0-man...
ghostty> gzipping man pages under /nix/store/zahslrs9r7i377jhblxdrz42d83jnxa9-ghostty-1.0.0-man/share/man/
ghostty> patching script interpreter paths in /nix/store/zahslrs9r7i377jhblxdrz42d83jnxa9-ghostty-1.0.0-man
ghostty> shrinking RPATHs of ELF executables and libraries in /nix/store/w9xypqw2r23sranky2gglh3rrnpqpif5-ghostty-1.0.0-terminfo
ghostty> checking for references to /tmp/nix-shell-3025988-0/nix-build-ghostty-1.0.0.drv-0/ in /nix/store/w9xypqw2r23sranky2gglh3rrnpqpif5-ghostty-1.0.0-terminfo...
ghostty> patching script interpreter paths in /nix/store/w9xypqw2r23sranky2gglh3rrnpqpif5-ghostty-1.0.0-terminfo
ghostty> Running phase: installCheckPhase
ghostty> Executing versionCheckPhase
ghostty> Did not find version 1.0.0 in the output of the command /nix/store/w8k53c0zkc212kazsfrlvscq0rx70wba-ghostty-1.0.0/bin/ghostty --version
ghostty> ghostty: error while loading shared libraries: libappstream.so.5: cannot open shared object file: No such file or directory
error: builder for '/nix/store/crmzr07hygrqszpqjh5yalbzkdgzhwq6-ghostty-1.0.0.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/v9xn9wpgvzblj37prrckrld981d34ykn-ghostty.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7hx97klx0dcdh48xkn9f29ihdawhi25w-ghostty-fish-completions.drv' failed to build
```
