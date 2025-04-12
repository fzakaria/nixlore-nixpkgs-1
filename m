From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Sat, 12 Apr 2025 22:01:27 +0000
Message-ID: <395169.c2799054542@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2799054542
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, it's not in nixpkgs#master yet and it's unclear whether it will be.

For anyone looking for a copy-paste solution, you can apply the fix locally with something like:
```shell
$ wget https://github.com/NixOS/nixpkgs/pull/398156.patch && git add *.patch # or replace path with fetchurl below
```
```nix
pkgs =                                         
  let                                                       
    importArgs = {                                          
      inherit system;                                       
      overlays = [ inputs.emacs-overlay.overlays.default ]; 
      config = {                                            
        allowUnfree = true;                                 
      };                                                    
    };                                                      
  in                                                        
  import ((import inputs.nixpkgs importArgs).applyPatches { 
    name = "nixpkgs-patched";                               
    src = inputs.nixpkgs;                                   
    patches = [ ./398156.patch ];                           
  }) importArgs;                                            
```
edit: seeing build issues with this:
```
checking for dlfunc... no
checking for gcc_jit_context_acquire in -lgccjit... yes
checking for libgccjit.h... yes
configure: error: The installed libgccjit failed to compile and run a test program using
the libgccjit library; see config.log for the details of the failure.
The test program can be found here:
<https://gcc.gnu.org/onlinedocs/jit/intro/tutorial01.html>.
You can try compiling it yourself to investigate the issues.
Please report the issue to your distribution if libgccjit was installed
through that.
You can find the instructions on how to compile and install libgccjit from
source on this site:
<https://gcc.gnu.org/wiki/JIT>.
```
```
configure:28121: result: no
configure:28440: checking for gcc_jit_context_acquire in -lgccjit
configure:28469: gcc -o conftest -g3 -O2 -I/nix/store/d6nlwvwygw1nvjzllsyx9b1dqr8v6b66-glib-2.82.5-dev/include -I/nix/store/d6nlwvwygw1nvjzllsyx9b1dqr8v6b66-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/iqnlanv2k2vy5y7zfgkksm46wzym7j1a-glib-2.82.5/lib/glib-2.0/include -I/nix/store/g67043f72rp9d9mmqvvwvkxrw69325kk-cairo-1.18.2-dev/include/cairo -I/nix/store/dz4llbkl59lp3n2233p8wfrd3kl10wbs-freetype-2.13.3-dev/include/freetype2 -I/nix/store/dz4llbkl59lp3n2233p8wfrd3kl10wbs-freetype-2.13.3-dev/include -I/nix/store/bzd0757m8860d38dc7fj8zcl4jigilp6-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/6rxa8ln8nbzh2gg5f7dz35z4s42j5iq6-librsvg-2.59.2-dev/include/librsvg-2.0 -I/nix/store/g67043f72rp9d9mmqvvwvkxrw69325kk-cairo-1.18.2-dev/include/cairo -I/nix/store/dz4llbkl59lp3n2233p8wfrd3kl10wbs-freetype-2.13.3-dev/include/freetype2 -I/nix/store/dz4llbkl59lp3n2233p8wfrd3kl10wbs-freetype-2.13.3-dev/include     conftest.c -lgccjit  -lsqlite3   -L/nix/store/rlyymfv1y40mhcjnp5n196s38dbc2yr4-cairo-1.18.2/lib -lcairo >&5 
cc1: note: '-g3' is not supported by the debug linker in use (set to 2)
configure:28469: $? = 0
configure:28481: result: yes
configure:28500: checking for libgccjit.h
configure:28500: gcc -c -g3 -O2 -I/nix/store/d6nlwvwygw1nvjzllsyx9b1dqr8v6b66-glib-2.82.5-dev/include -I/nix/store/d6nlwvwygw1nvjzllsyx9b1dqr8v6b66-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/iqnlanv2k2vy5y7zfgkksm46wzym7j1a-glib-2.82.5/lib/glib-2.0/include -I/nix/store/g67043f72rp9d9mmqvvwvkxrw69325kk-cairo-1.18.2-dev/include/cairo -I/nix/store/dz4llbkl59lp3n2233p8wfrd3kl10wbs-freetype-2.13.3-dev/include/freetype2 -I/nix/store/dz4llbkl59lp3n2233p8wfrd3kl10wbs-freetype-2.13.3-dev/include -I/nix/store/bzd0757m8860d38dc7fj8zcl4jigilp6-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/6rxa8ln8nbzh2gg5f7dz35z4s42j5iq6-librsvg-2.59.2-dev/include/librsvg-2.0 -I/nix/store/g67043f72rp9d9mmqvvwvkxrw69325kk-cairo-1.18.2-dev/include/cairo -I/nix/store/dz4llbkl59lp3n2233p8wfrd3kl10wbs-freetype-2.13.3-dev/include/freetype2 -I/nix/store/dz4llbkl59lp3n2233p8wfrd3kl10wbs-freetype-2.13.3-dev/include    conftest.c >&5
cc1: note: '-g3' is not supported by the debug linker in use (set to 2)
configure:28500: $? = 0
configure:28500: result: yes
configure:28564: gcc -o conftest -g3 -O2 -I/nix/store/d6nlwvwygw1nvjzllsyx9b1dqr8v6b66-glib-2.82.5-dev/include -I/nix/store/d6nlwvwygw1nvjzllsyx9b1dqr8v6b66-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/iqnlanv2k2vy5y7zfgkksm46wzym7j1a-glib-2.82.5/lib/glib-2.0/include -I/nix/store/g67043f72rp9d9mmqvvwvkxrw69325kk-cairo-1.18.2-dev/include/cairo -I/nix/store/dz4llbkl59lp3n2233p8wfrd3kl10wbs-freetype-2.13.3-dev/include/freetype2 -I/nix/store/dz4llbkl59lp3n2233p8wfrd3kl10wbs-freetype-2.13.3-dev/include -I/nix/store/bzd0757m8860d38dc7fj8zcl4jigilp6-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/6rxa8ln8nbzh2gg5f7dz35z4s42j5iq6-librsvg-2.59.2-dev/include/librsvg-2.0 -I/nix/store/g67043f72rp9d9mmqvvwvkxrw69325kk-cairo-1.18.2-dev/include/cairo -I/nix/store/dz4llbkl59lp3n2233p8wfrd3kl10wbs-freetype-2.13.3-dev/include/freetype2 -I/nix/store/dz4llbkl59lp3n2233p8wfrd3kl10wbs-freetype-2.13.3-dev/include     conftest.c -lgccjit -lsqlite3   -L/nix/store/rlyymfv1y40mhcjnp5n196s38dbc2yr4-cairo-1.18.2/lib -lcairo >&5 
cc1: note: '-g3' is not supported by the debug linker in use (set to 2)
configure:28564: $? = 0
configure:28564: ./conftest
dyld[45844]: Library not loaded: /nix/store/gxlnchcijz1z3dsr047hpxy5w1sdyc9m-libgccjit-14-20241116/lib/libgccjit.0.dylib
  Referenced from: <6DD2A5B5-F606-335F-B6C8-1EE8BA37512F> /private/tmp/nix-build-emacs-git-pgtk-20250412.0.drv-1/source/conftest
  Reason: tried: '/nix/store/gxlnchcijz1z3dsr047hpxy5w1sdyc9m-libgccjit-14-20241116/lib/libgccjit.0.dylib' (duplicate LC_RPATH '@loader_path'), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/gxlnchcijz1z3dsr047hpxy5w1sdyc9m-libgccjit-14-20241116/lib/libgccjit.0.dylib' (no such file), '/nix/store/gxlnchcijz1z3dsr047hpxy5w1sdyc9m-libgccjit-14-20241116/lib/libgccjit.0.dylib' (duplicate LC_RPATH '@loader_path'), '/usr/local/lib/libgccjit.0.dylib' (no such file), '/usr/lib/libgccjit.0.dylib' (no such file, not in dyld cache)
./configure: line 3627: 45844 Abort trap: 6           ./conftest$ac_exeext
configure:28564: $? = 134
configure: program exited with status 134
```
