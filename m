From: "hgmich" <hgmich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gerbil 0.18 cannot produce working executables on macOS
Date: Mon, 11 Dec 2023 03:21:21 +0000
Message-ID: <272967.c1849262671@nixpkgs.nixlore.dev>
In-Reply-To: <272967@nixpkgs.nixlore.dev>
References: <272967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272967#issuecomment-1849262671
X-GitHub-Login: hgmich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running with `nix develop -i` produces demonstrably the same results (attached at end). Note the env is clean enough that even `USER` has to be set. In addition, building derivations happens in isolation from the user environment and shouldn't be affected by any environment variables set as the nix builder sets up a clean environment.

---
```console
$ nix develop -i                                                                                                                                                                                          
bash-5.2$ export      
declare -x AR="ar"
declare -x AS="as"
declare -x CC="clang"
declare -x CONFIG_SHELL="/nix/store/x1xxsh1gp6y389hyl40a0i74dkxiprl7-bash-5.2-p15/bin/bash"
declare -x CXX="clang++"
declare -x EDITOR="nano"
declare -x GPG_TTY="/dev/ttys014"
declare -x HOMEBREW_NO_AUTO_UPDATE="1"
declare -x HOST_PATH="/nix/store/fvwpdi9zj1dw6nk2ncgg93iz7m8d6y9f-gerbil-0.18/bin:/nix/store/y9v9z7wsqp7c7r5rd980s9p5mrs7sl93-hello-0.1.0/bin:/nix/store/h0fgpyxfav7ybnw5sdg8jpyv9f95x4w0-coreutils-9.3/bin:/nix/store/zr6klxfjzpdr2674ly1f4fix7ig57mjr-findutils-4.9.0/bin:/nix/store/94j70ziq1zp2mj0fs2fzi49j7q3mdhba-diffutils-3.10/bin:/nix/store/nddzbf5pifm77kksh25xwiy2g9kqqm9f-gnused-4.9/bin:/nix/store/98v0v3bwzgkcwsz4anjip62d2k3gz352-gnugrep-3.11/bin:/nix/store/blggp459hvq6swvr8nlxblkdn7ayw8y7-gawk-5.2.2/bin:/nix/store/g9z0hg6snhg5834p14yw4bx6ilcffr8b-gnutar-1.35/bin:/nix/store/6g3nq5hply5p2v3xzlg0i9qqgzr30w1d-gzip-1.13/bin:/nix/store/dq6dsprg57r5wqlc4yzcnkbfxdhfcd3f-bzip2-1.0.8-bin/bin:/nix/store/6kxdgmbgwdq4y42r9qhgdky312v5d7x0-gnumake-4.4.1/bin:/nix/store/x1xxsh1gp6y389hyl40a0i74dkxiprl7-bash-5.2-p15/bin:/nix/store/j34fimsig5s1zsf2f5dkw9a8sv5zpskg-patch-2.7.6/bin:/nix/store/96bznf6bjdghshgj3a2hm16gk3nngbcx-xz-5.4.4-bin/bin:/nix/store/ckbx2qla8zxic5k2d549qdhkbwrpa4q6-file-5.45/bin"
declare -x IN_NIX_SHELL="impure"
declare -x LD="ld"
declare -x LD_DYLD_PATH="/usr/lib/dyld"
declare -x MACOSX_DEPLOYMENT_TARGET="11.0"
declare -x NIX_BINTOOLS="/nix/store/ydcx9rj4gf3dxm1kc0lx7l5d5vrjdwp2-cctools-binutils-darwin-wrapper-16.0.6-973.0.1"
declare -x NIX_BINTOOLS_WRAPPER_TARGET_HOST_aarch64_apple_darwin="1"
declare -x NIX_BUILD_CORES="10"
declare -x NIX_BUILD_TOP="/tmp/nix-shell.onEYPb"
declare -x NIX_CC="/nix/store/3fpl3hs6ii820yxp0rbafx5phnmj8ng7-clang-wrapper-16.0.6"
declare -x NIX_CC_WRAPPER_TARGET_HOST_aarch64_apple_darwin="1"
declare -x NIX_CFLAGS_COMPILE=" -frandom-seed=dmly2qj5lp -isystem /nix/store/kn42w75jaxn67cwasjc8bamvqvvmwj4j-libcxx-16.0.6-dev/include -isystem /nix/store/x26rhb948xf8jxqcrrm431qda6pgpjn1-libcxxabi-16.0.6-dev/include -isystem /nix/store/vlajrml5iynvz4b6g1hivjdwa7614g8q-compiler-rt-libc-16.0.6-dev/include -iframework /nix/store/7aiqcq3qjyy3cx3c2qafcv1q559hgbbc-apple-framework-CoreFoundation-11.0.0/Library/Frameworks -isystem /nix/store/bj25mj5bpvbx03gqzf7hbpk6n7w4khr6-libobjc-11.0.0/include -isystem /nix/store/kn42w75jaxn67cwasjc8bamvqvvmwj4j-libcxx-16.0.6-dev/include -isystem /nix/store/x26rhb948xf8jxqcrrm431qda6pgpjn1-libcxxabi-16.0.6-dev/include -isystem /nix/store/vlajrml5iynvz4b6g1hivjdwa7614g8q-compiler-rt-libc-16.0.6-dev/include -iframework /nix/store/7aiqcq3qjyy3cx3c2qafcv1q559hgbbc-apple-framework-CoreFoundation-11.0.0/Library/Frameworks -isystem /nix/store/bj25mj5bpvbx03gqzf7hbpk6n7w4khr6-libobjc-11.0.0/include"
declare -x NIX_DONT_SET_RPATH="1"
declare -x NIX_DONT_SET_RPATH_FOR_BUILD="1"
declare -x NIX_ENFORCE_NO_NATIVE="1"
declare -x NIX_GCROOT="/nix/store/dmly2qj5lpsg9vl1qsmbnw34xvcl1f7z-nix-shell-env"
declare -x NIX_HARDENING_ENABLE="fortify fortify3 stackprotector pic strictoverflow format relro bindnow"
declare -x NIX_IGNORE_LD_THROUGH_GCC="1"
declare -x NIX_LDFLAGS=" -L/nix/store/vf7k7l7ny35g1nmninaqjbryl2xqkag5-libcxx-16.0.6/lib -L/nix/store/x622mzi1g7v7nh7zq5r8d0nxbhrg9px3-libcxxabi-16.0.6/lib -L/nix/store/l92ls1vba62zsywdj81hlgmgx5adn6bn-compiler-rt-libc-16.0.6/lib -L/nix/store/bj25mj5bpvbx03gqzf7hbpk6n7w4khr6-libobjc-11.0.0/lib -L/nix/store/vf7k7l7ny35g1nmninaqjbryl2xqkag5-libcxx-16.0.6/lib -L/nix/store/x622mzi1g7v7nh7zq5r8d0nxbhrg9px3-libcxxabi-16.0.6/lib -L/nix/store/l92ls1vba62zsywdj81hlgmgx5adn6bn-compiler-rt-libc-16.0.6/lib -L/nix/store/bj25mj5bpvbx03gqzf7hbpk6n7w4khr6-libobjc-11.0.0/lib"
declare -x NIX_NO_SELF_RPATH="1"
declare -x NIX_PATH="darwin-config=/.nixpkgs/darwin-configuration.nix:/nix/var/nix/profiles/per-user/root/channels"
declare -x NIX_PROFILES="/nix/var/nix/profiles/default /run/current-system/sw /etc/profiles/per-user/ /.nix-profile"
declare -x NIX_REMOTE="daemon"
declare -x NIX_SSL_CERT_FILE="/etc/ssl/certs/ca-certificates.crt"
declare -x NIX_STORE="/nix/store"
declare -x NIX_USER_PROFILE_DIR="/nix/var/nix/profiles/per-user/"
declare -x NM="nm"
declare -x OLDPWD=""
declare -x PAGER="less -R"
declare -x PATH="/nix/store/3fpl3hs6ii820yxp0rbafx5phnmj8ng7-clang-wrapper-16.0.6/bin:/nix/store/a5v30qll5i02vr9y97bk1rdx3mm6kvlm-clang-16.0.6/bin:/nix/store/h0fgpyxfav7ybnw5sdg8jpyv9f95x4w0-coreutils-9.3/bin:/nix/store/ydcx9rj4gf3dxm1kc0lx7l5d5vrjdwp2-cctools-binutils-darwin-wrapper-16.0.6-973.0.1/bin:/nix/store/vpnp0c420cjmx82g05jq3nm5skdrblvk-cctools-binutils-darwin-16.0.6-973.0.1/bin:/nix/store/fvwpdi9zj1dw6nk2ncgg93iz7m8d6y9f-gerbil-0.18/bin:/nix/store/y9v9z7wsqp7c7r5rd980s9p5mrs7sl93-hello-0.1.0/bin:/nix/store/h0fgpyxfav7ybnw5sdg8jpyv9f95x4w0-coreutils-9.3/bin:/nix/store/zr6klxfjzpdr2674ly1f4fix7ig57mjr-findutils-4.9.0/bin:/nix/store/94j70ziq1zp2mj0fs2fzi49j7q3mdhba-diffutils-3.10/bin:/nix/store/nddzbf5pifm77kksh25xwiy2g9kqqm9f-gnused-4.9/bin:/nix/store/98v0v3bwzgkcwsz4anjip62d2k3gz352-gnugrep-3.11/bin:/nix/store/blggp459hvq6swvr8nlxblkdn7ayw8y7-gawk-5.2.2/bin:/nix/store/g9z0hg6snhg5834p14yw4bx6ilcffr8b-gnutar-1.35/bin:/nix/store/6g3nq5hply5p2v3xzlg0i9qqgzr30w1d-gzip-1.13/bin:/nix/store/dq6dsprg57r5wqlc4yzcnkbfxdhfcd3f-bzip2-1.0.8-bin/bin:/nix/store/6kxdgmbgwdq4y42r9qhgdky312v5d7x0-gnumake-4.4.1/bin:/nix/store/x1xxsh1gp6y389hyl40a0i74dkxiprl7-bash-5.2-p15/bin:/nix/store/j34fimsig5s1zsf2f5dkw9a8sv5zpskg-patch-2.7.6/bin:/nix/store/96bznf6bjdghshgj3a2hm16gk3nngbcx-xz-5.4.4-bin/bin:/nix/store/ckbx2qla8zxic5k2d549qdhkbwrpa4q6-file-5.45/bin:/.nix-profile/bin:/etc/profiles/per-user//bin:/run/current-system/sw/bin:/nix/var/nix/profiles/default/bin:/usr/local/bin:/usr/bin:/usr/sbin:/bin:/sbin:/opt/homebrew/bin"
declare -x PATH_LOCALE="/nix/store/3h3xsrfkadkm34f0316k18la5f1mchak-adv_cmds-119-locale/share/locale"
declare -x PWD="/Users/cepheus/projects/gerbil/hello-world"
declare -x RANLIB="ranlib"
declare -x SHLVL="1"
declare -x SIZE="size"
declare -x SOURCE_DATE_EPOCH="315532800"
declare -x SSH_AUTH_SOCK="/Users/cepheus/.gnupg/S.gpg-agent.ssh"
declare -x STRINGS="strings"
declare -x STRIP="strip"
declare -x TEMP="/tmp/nix-shell.onEYPb"
declare -x TEMPDIR="/tmp/nix-shell.onEYPb"
declare -x TERM="dumb"
declare -x TERMINFO_DIRS="/.nix-profile/share/terminfo:/etc/profiles/per-user//share/terminfo:/run/current-system/sw/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/usr/share/terminfo"
declare -x TILT_HOST="0.0.0.0"
declare -x TMP="/tmp/nix-shell.onEYPb"
declare -x TMPDIR="/tmp/nix-shell.onEYPb"
declare -x XDG_CONFIG_DIRS="/.nix-profile/etc/xdg:/etc/profiles/per-user//etc/xdg:/run/current-system/sw/etc/xdg:/nix/var/nix/profiles/default/etc/xdg"
declare -x XDG_DATA_DIRS=":/.nix-profile/share:/etc/profiles/per-user//share:/run/current-system/sw/share:/nix/var/nix/profiles/default/share"
declare -x __NIX_DARWIN_SET_ENVIRONMENT_DONE="1"
declare -x __darwinAllowLocalNetworking=""
declare -x __impureHostDeps="/bin/sh /usr/lib/libSystem.B.dylib /usr/lib/system/libunc.dylib /dev/zero /dev/random /dev/urandom /bin/sh"
declare -x __propagatedImpureHostDeps=""
declare -x __propagatedSandboxProfile=""
declare -x __sandboxProfile=""
declare -x __structuredAttrs=""
declare -x buildInputs="/nix/store/fvwpdi9zj1dw6nk2ncgg93iz7m8d6y9f-gerbil-0.18 /nix/store/y9v9z7wsqp7c7r5rd980s9p5mrs7sl93-hello-0.1.0"
declare -x buildPhase=$'{ echo "------------------------------------------------------------";\n  echo " WARNING: the existence of this path is not guaranteed.";\n  echo " It is an internal implementation detail for pkgs.mkShell.";\n  echo "------------------------------------------------------------";\n  echo;\n  # Record all build inputs as runtime dependencies\n  export;\n} >> "$out"\n'
declare -x builder="/nix/store/x1xxsh1gp6y389hyl40a0i74dkxiprl7-bash-5.2-p15/bin/bash"
declare -x cmakeFlags=""
declare -x configureFlags=""
declare -x depsBuildBuild=""
declare -x depsBuildBuildPropagated=""
declare -x depsBuildTarget=""
declare -x depsBuildTargetPropagated=""
declare -x depsHostHost=""
declare -x depsHostHostPropagated=""
declare -x depsTargetTarget=""
declare -x depsTargetTargetPropagated=""
declare -x doCheck=""
declare -x doInstallCheck=""
declare -x dontAddDisableDepTrack="1"
declare -x mesonFlags=""
declare -x name="nix-shell-env"
declare -x nativeBuildInputs=""
declare -x out="/Users/cepheus/projects/gerbil/hello-world/outputs/out"
declare -x outputs="out"
declare -x patches=""
declare -x phases="buildPhase"
declare -x preferLocalBuild="1"
declare -x propagatedBuildInputs=""
declare -x propagatedNativeBuildInputs=""
declare -x shell="/nix/store/x1xxsh1gp6y389hyl40a0i74dkxiprl7-bash-5.2-p15/bin/bash"
declare -x shellHook=""
declare -x stdenv="/nix/store/2a1pjx5crgygz7wbvl1lmp49n6apfp8r-stdenv-darwin"
declare -x strictDeps=""
declare -x system="aarch64-darwin"
bash-5.2$ gerbil build
*** ERROR IN gerbil/tools/gxpkg#main -- Unbound OS environment variable
(getenv "USER")
--- continuation backtrace:
0  ##primordial-exception-handler-hook                                                
1  gerbil/tools/gxpkg#main                                                            
bash-5.2$ export USER=cepheus
bash-5.2$ gerbil build       
... build in current directory
... compile hello/lib
... compile hello/main
... compile exe hello/main -> /Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello
/tmp/gxc.1702264717.251315/cepheus__hello__main.scm:
/Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello.scmx:
/tmp/gxc.1702264717.251315/cepheus__hello__main.c:
/Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello.c:
/Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello_.c:
bash-5.2$ .gerbil/bin/hello  
dyld[51059]: Library not loaded: /private/tmp/nix-build-gerbil-0.18.drv-0/source/build/lib/libgerbil.so
  Referenced from: <no uuid> /Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello
  Reason: tried: '/private/tmp/nix-build-gerbil-0.18.drv-0/source/build/lib/libgerbil.so' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/private/tmp/nix-build-gerbil-0.18.drv-0/source/build/lib/libgerbil.so' (no such file), '/private/tmp/nix-build-gerbil-0.18.drv-0/source/build/lib/libgerbil.so' (no such file), '/usr/local/lib/libgerbil.so' (no such file), '/usr/lib/libgerbil.so' (no such file, not in dyld cache)
Abort trap: 6
```
