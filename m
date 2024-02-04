From: "dereklhansen" <dereklhansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rPackages.rhdf5 on aarch64-darwin
Date: Sun, 04 Feb 2024 01:01:29 +0000
Message-ID: <286190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286190
X-GitHub-Login: dereklhansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I build rPackages.rhdf5 on aarch-darwin (M2 Macbook AIR), I get the following build error. I don't get this build error on X86-64 NixOS:
```
error: builder for '/nix/store/4c8gaaivj0z9y22spbrkijidkn7hc1rl-r-rhdf5-2.46.1.drv' failed with exit code 1;
       last 10 log lines:
       > h5testLock.c:3:6: note: conflicting prototype is here
       > SEXP _h5fileLock(SEXP _file_name) {
       >      ^
       > h5testLock.c:20:3: error: call to undeclared function 'close'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >   close(fd);
       >   ^
       > 1 warning and 1 error generated.
       > make: *** [/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/etc/Makeconf:191: h5testLock.o] Error 1
       > ERROR: compilation failed for package 'rhdf5'
       > * removing '/nix/store/flphan5p7pfwd4yb05yqvhdiv5czd145-r-rhdf5-2.46.1/library/rhdf5'
       For full logs, run 'nix log /nix/store/4c8gaaivj0z9y22spbrkijidkn7hc1rl-r-rhdf5-2.46.1.drv'.
```
### Steps To Reproduce
Steps to reproduce the behavior:
```
{ nixpkgs ? import <nixpkgs> { } }:

let
  R-with-my-packages = nixpkgs.rWrapper.override{
    packages = with nixpkgs.rPackages; [
      # sf
      rhdf5
    ]; };

in

nixpkgs.stdenv.mkDerivation {
  name = "rOnly";

  buildInputs = [
    R-with-my-packages
  ];
}
```
Then run:
```
nix-shell -I nixpkgs=/Users/dereklh/projects/nixpkgs default.nix
```
Full build log:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/m2ayr5nm8pv5ksiygbskzx1fzhcrvr17-rhdf5_2.46.1.tar.gz
source root is rhdf5
setting SOURCE_DATE_EPOCH to timestamp 1701302566 of file rhdf5/configure
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/1hy1bqjpjjzpyvmwlvsib1a4419l6x6d-rhdf5.patch
patching file src/Makevars
patching file src/h5testLock.c
patching file src/h5testLock.h
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
During startup - Warning messages:
1: Setting LC_CTYPE failed, using "C" 
2: Setting LC_TIME failed, using "C" 
3: Setting LC_MESSAGES failed, using "C" 
4: Setting LC_MONETARY failed, using "C" 
* installing *source* package 'rhdf5' ...
** using staged installation
configure: creating ./config.status
config.status: creating src/external_filters.h
** libs
using C compiler: 'clang version 16.0.6'
using C++ compiler: 'clang version 16.0.6'
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5.c -o H5.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5A.c -o H5A.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5D.c -o H5D.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5E.c -o H5E.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5F.c -o H5F.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5G.c -o H5G.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5I.c -o H5I.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5L.c -o H5L.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5O.c -o H5O.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5P.c -o H5P.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5R.c -o H5R.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5S.c -o H5S.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5S_extras.c -o H5S_extras.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5T.c -o H5T.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5T_extras.c -o H5T_extras.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5Z.c -o H5Z.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c H5constants.c -o H5constants.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/c++ -std=gnu++17 -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c HandleList.cpp -o HandleList.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c HandleListWrap.c -o HandleListWrap.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c bit64conversion.c -o bit64conversion.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c external_filters.c -o external_filters.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c h5dump.c -o h5dump.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c h5ls.c -o h5ls.o
/nix/store/65lhhpbfnsf9b3knd4q2l49y7107fisp-clang-wrapper-16.0.6/bin/cc -I"/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/include" -DNDEBUG  -I'/nix/store/r2kgiwr21h7l4lzfidn8zz0vix802n4c-r-Rhdf5lib-1.24.1/library/Rhdf5lib/include' -isystem /nix/store/kyli5id9l0wsffh1lwrsacg498fyxqax-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c h5testLock.c -o h5testLock.o
In file included from h5testLock.c:1:
./h5testLock.h:4:6: warning: a function declaration without a prototype is deprecated in all versions of C and is treated as a zero-parameter prototype in C2x, conflicting with a subsequent definition [-Wdeprecated-non-prototype]
SEXP _h5fileLock();
     ^
h5testLock.c:3:6: note: conflicting prototype is here
SEXP _h5fileLock(SEXP _file_name) {
     ^
h5testLock.c:20:3: error: call to undeclared function 'close'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  close(fd);
  ^
1 warning and 1 error generated.
make: *** [/nix/store/pm66l2hwpy43sswnw6ii9gvb9vyv07nc-R-4.3.2/lib/R/etc/Makeconf:191: h5testLock.o] Error 1
ERROR: compilation failed for package 'rhdf5'
* removing '/nix/store/flphan5p7pfwd4yb05yqvhdiv5czd145-r-rhdf5-2.46.1/library/rhdf5'
```
### Notify maintainers
@jbedo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
dereklh@derekMacbook> nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/8rrzq23h2zq7sv5l2vhw44kls5w0f654-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286190
