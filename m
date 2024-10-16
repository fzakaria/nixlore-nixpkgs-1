From: "lukash" <lukash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd wrapper script breaks clangd for ARM by adding unwanted x86_64 include paths
Date: Wed, 16 Oct 2024 11:48:50 +0000
Message-ID: <348791.c2416585595@nixpkgs.nixlore.dev>
In-Reply-To: <348791@nixpkgs.nixlore.dev>
References: <348791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348791#issuecomment-2416585595
X-GitHub-Login: lukash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to compile:
```
error: builder for '/nix/store/b90h9vb6hlhfx1sgpwzshq1l8sb4dxvj-compiler-rt-libc-arm-none-eabi-17.0.6.drv' failed with exit code 1;
       last 10 log lines:
       > In file included from /build/compiler-rt-src-17.0.6/compiler-rt/lib/builtins/arm/sync_fetch_and_max_4.S:14:
       > /build/compiler-rt-src-17.0.6/compiler-rt/lib/builtins/arm/sync-ops.h:22:2: error: #error DMB is only supported on ARMv6+
       >    22 | #error DMB is only supported on ARMv6+
       >       |  ^~~~~
       > [121/163] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-arm.dir/truncdfhf2.c.obj
       > [122/163] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-arm.dir/clear_cache.c.obj
       > [123/163] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-arm.dir/udivdi3.c.obj
       > [124/163] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-arm.dir/umoddi3.c.obj
       > [125/163] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-arm.dir/udivmoddi4.c.obj
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/b90h9vb6hlhfx1sgpwzshq1l8sb4dxvj-compiler-rt-libc-arm-none-eabi-17.0.6.drv'.
error: 1 dependencies of derivation '/nix/store/84m5zmi8mbky1w820br75qiar08ni6b1-arm-none-eabi-clang-wrapper-17.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mnpp04ng9sh54hlkgyzabyv4hfd78i9b-clang-tools-17.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3614i6ylbwdp6pzcrpj23wppxbrj9ak2-nix-shell-env.drv' failed to build
direnv: nix-direnv: Evaluating current devShell failed. Falling back to previous environment!
direnv: using flake /home/lu/dev/nixcfg/dev/
warning: Git tree '/home/lu/dev/nixcfg' is dirty
warning: Git tree '/home/lu/dev/nixcfg' is dirty
direnv: nix-direnv: Renewed cache
direnv: export +AR +AS +CC +CONFIG_SHELL +CXX +GETTEXTDATADIRS_FOR_BUILD +HOST_PATH +IN_NIX_SHELL +LD +NIX_BINTOOLS +NIX_BINTOOLS_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu +NIX_BUILD_CORES +NIX_CC +NIX_CC_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu +NIX_CFLAGS_COMPILE +NIX_DIRENV_DID_FALLBACK +NIX_ENFORCE_NO_NATIVE +NIX_HARDENING_ENABLE +NIX_LDFLAGS +NIX_SHELL_ID +NIX_STORE +NM +OBJCOPY +OBJDUMP +QMAKE +QMAKEMODULES +QMAKEPATH +RANLIB +READELF +SIZE +SOURCE_DATE_EPOCH +STRINGS +STRIP +XML_CATALOG_FILES +__structuredAttrs +buildInputs +buildPhase +builder +cmakeFlags +configureFlags +depsBuildBuild +depsBuildBuildPropagated +depsBuildTarget +depsBuildTargetPropagated +depsHostHost +depsHostHostPropagated +depsTargetTarget +depsTargetTargetPropagated +doCheck +doInstallCheck +dontAddDisableDepTrack +mesonFlags +name +nativeBuildInputs +out +outputs +patches +phases +preferLocalBuild +propagatedBuildInputs +propagatedNativeBuildInputs +shell +shellHook +stdenv +strictDeps +system ~PATH ~XDG_DATA_DIRS
```
I also tried version 18 and that one took several hours to compile llvm to then fail on the same error (the above failed immediately).

I don't think it even makes sense to use cross-compiled clang-tools.
