From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim-unwrapped
Date: Sun, 22 Dec 2024 20:45:54 +0000
Message-ID: <366245.c2558593607@nixpkgs.nixlore.dev>
In-Reply-To: <366245@nixpkgs.nixlore.dev>
References: <366245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366245#issuecomment-2558593607
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also getting a new build failure for neovim-unwrapped on NixOS x86_64, so maybe not just darwin (and maybe not a darwin change)?

EDIT: Different build error though, and building `neovim-unwrapped` directly works, so my failure may be treesitter issues?

my build failure
```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/w7r4jcpq2slsz9hsb5qhwd9zlfmr2c0p-neovim-unwrapped-0.10.3.drv^*'
structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/hrshr1wl432an5d92psqn4ajkndvsyva-source
source root is source
Running phase: patchPhase
applying patch /nix/store/jnp9n2x9cdvl47da3656illrd3p2qvb5-system_rplugin_manifest.patch
patching file runtime/autoload/remote/host.vim
patching file runtime/plugin/rplugin.vim
Hunk #1 succeeded at 56 (offset 2 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/>
-- The C compiler identification is GNU 13.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Found GNU Make at /nix/store/9y5kd90fdbrq3r4yc9mpqn82f93zdgyq-gnumake-4.4.1/bin/make
-- CMAKE_INSTALL_PREFIX=/nix/store/8h6i36wx1c8kv7lm3qw9qb3bd067jw0p-neovim-unwrapped-0.10.3
-- CMAKE_BUILD_TYPE=Release
-- Using Lua interpreter: /nix/store/gmlh4i8cb8cffj4hki87rxj3l0zjn1mk-luajit-2.1.1713773202-env/bin/luajit
-- Using Lua interpreter for code generation: /nix/store/6dclvc3x4pbf1yj1hakpaka8nzq6zskd-luajit-2.1.1713773202-env/bin/luajit
-- Using Lua compiler: /nix/store/6dclvc3x4pbf1yj1hakpaka8nzq6zskd-luajit-2.1.1713773202-env/bin/luajit -b -s %s -
-- Found Luv: /nix/store/k1l31yq73bbx9sqi0lfgx1926dslvr7w-libluv-1.48.0-2/lib/libluv.so (Required is at least version "1.43.0")
-- Found Iconv: /nix/store/lw21wr626v5sdcaxxkv2k4zf1121hfc9-glibc-2.40-36-dev/include
-- Looking for dlopen in dl
-- Looking for dlopen in dl - found
-- Looking for kstat_lookup in kstat
-- Looking for kstat_lookup in kstat - not found
-- Looking for kvm_open in kvm
-- Looking for kvm_open in kvm - not found
-- Looking for gethostbyname in nsl
-- Looking for gethostbyname in nsl - not found
-- Looking for perfstat_cpu in perfstat
-- Looking for perfstat_cpu in perfstat - not found
-- Looking for clock_gettime in rt
-- Looking for clock_gettime in rt - found
-- Looking for sendfile in sendfile
-- Looking for sendfile in sendfile - not found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found Libuv: /nix/store/scb132gc1zzd904zibk2mz0q5q42z0ym-libuv-1.48.0/lib/libuv.so (Required is at least version "1.28.0")
-- Found Libvterm: /nix/store/ddy4848h65gdpdl1yzy4pz8n6jgaagmr-libvterm-neovim-0.3.3/include (found suitable version "0.3.3", minimum required is "0.3.3")
-- Found Lpeg: /nix/store/gmlh4i8cb8cffj4hki87rxj3l0zjn1mk-luajit-2.1.1713773202-env/lib/lua/5.1/lpeg.so
-- Found Msgpack: /nix/store/g9ra9yna2cd89n4hypyawzyds6342asn-msgpack-c-6.1.0/lib/libmsgpack-c.so (found suitable version "6.1.0", minimum required is "1.0.0")
-- Found Treesitter: /nix/store/wvm77s49f66dbzzjimclpc2fa4iipxyx-tree-sitter-0.24.3/lib/libtree-sitter.so (Required is at least version "0.20.9")
-- Found Unibilium: /nix/store/860wmkk3q7nza7811dgl6dn1x90wbv00-unibilium-2.1.2/include (Required is at least version "2.0")
-- Performing Test HAVE_WORKING_LIBINTL
-- Performing Test HAVE_WORKING_LIBINTL - Success
-- Looking for _nl_msg_cat_cntr
-- Looking for _nl_msg_cat_cntr - found
-- Found Libintl:
-- Found Luajit: /nix/store/gmlh4i8cb8cffj4hki87rxj3l0zjn1mk-luajit-2.1.1713773202-env/lib/libluajit-5.1.so
-- Performing Test HAS_FSTACK_PROTECTOR_STRONG_FLAG
-- Performing Test HAS_FSTACK_PROTECTOR_STRONG_FLAG - Success
...skipping...
      |         ^
/build/source/src/cjson/lua_cjson.c: In function 'json_destroy_config':
/build/source/src/cjson/lua_cjson.c:472:11: note: returned from 'lua_touserdata'
  472 |     cfg = lua_touserdata(l, 1);
      |           ^
[ 94%] Built target nvim_bin
[ 94%] Generating syntax/vim/generated.vim
[ 94%] Generating pack/dist/opt/matchit/doc/tags
[ 94%] Generating doc/tags
[ 94%] Generating nvim.pot
[ 94%] Built target nvim_runtime
[ 94%] Generating cs.cp1250.mo
[ 94%] Generating ja.euc-jp.mo
[ 94%] Generating sk.cp1250.mo
[ 94%] Generating da.mo
[ 94%] Generating ca.mo
[ 94%] Generating en_GB.mo
[ 94%] Generating de.mo
[ 94%] Generating nb.mo
[100%] Generating fr.mo
[100%] Generating fi.mo
[100%] Generating ga.mo
[100%] Generating it.mo
[100%] Generating af.mo
[100%] Generating cs.mo
[100%] Generating ja.mo
[100%] Generating eo.mo
[100%] Generating nl.mo
[100%] Generating es.mo
[100%] Generating no.mo
[100%] Generating ko.UTF-8.mo
[100%] Generating pl.UTF-8.mo
[100%] Generating pt_BR.mo
[100%] Generating ru.mo
[100%] Generating sk.mo
[100%] Generating uk.mo
[100%] Generating sv.mo
[100%] Generating tr.mo
[100%] Generating vi.mo
[100%] Generating zh_TW.UTF-8.mo
[100%] Generating zh_CN.UTF-8.mo
[100%] Built target nvim_translations
[100%] Built target nvim
Install the project...
-- Install configuration: "Release"
-- Set non-toolchain portion of runtime path of "/nix/store/8h6i36wx1c8kv7lm3qw9qb3bd067jw0p-neovim-unwrapped-0.10.3/bin/nvim" to ""
Running phase: fixupPhase
separating debug info from /nix/store/8h6i36wx1c8kv7lm3qw9qb3bd067jw0p-neovim-unwrapped-0.10.3/bin/nvim (build ID f165b736f890dc41ddbc18d09c75aece40d2c7e6)
shrinking RPATHs of ELF executables and libraries in /nix/store/8h6i36wx1c8kv7lm3qw9qb3bd067jw0p-neovim-unwrapped-0.10.3
shrinking /nix/store/8h6i36wx1c8kv7lm3qw9qb3bd067jw0p-neovim-unwrapped-0.10.3/bin/nvim
checking for references to /build/ in /nix/store/8h6i36wx1c8kv7lm3qw9qb3bd067jw0p-neovim-unwrapped-0.10.3...
gzipping man pages under /nix/store/8h6i36wx1c8kv7lm3qw9qb3bd067jw0p-neovim-unwrapped-0.10.3/share/man/
patching script interpreter paths in /nix/store/8h6i36wx1c8kv7lm3qw9qb3bd067jw0p-neovim-unwrapped-0.10.3
/nix/store/8h6i36wx1c8kv7lm3qw9qb3bd067jw0p-neovim-unwrapped-0.10.3/share/nvim/runtime/macros/less.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/8h6i36wx1c8kv7lm3qw9qb3bd067jw0p-neovim-unwrapped-0.10.3/lib /nix/store/8h6i36wx1c8kv7lm3qw9qb3bd067jw0p-neovim-unwrapped-0.10.3/bin
Running phase: installCheckPhase
Executing versionCheckPhase
versionCheckHook: /nix/store/8h6i36wx1c8kv7lm3qw9qb3bd067jw0p-neovim-unwrapped-0.10.3/bin/neovim-unwrapped was not found, or is not an executable
```
