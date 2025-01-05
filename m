From: "hashelq" <hashelq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.pyliblo and carla
Date: Sun, 05 Jan 2025 01:18:47 +0000
Message-ID: <371025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371025
X-GitHub-Login: hashelq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build carla/pyliblo

## Build log

Build Log
<pre>
this derivation will be built:
  /nix/store/xkads06kzzcprgismkki9hhmm5lsbk2y-python3.12-pyliblo-0.10.0.drv
building '/nix/store/xkads06kzzcprgismkki9hhmm5lsbk2y-python3.12-pyliblo-0.10.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/7wqyb1sjxfchi52zw4miwbi6nv45a2w0-pyliblo-0.10.0.tar.gz
source root is pyliblo-0.10.0
setting SOURCE_DATE_EPOCH to timestamp 1428998296 of file pyliblo-0.10.0/setup.cfg
Running phase: patchPhase
applying patch /nix/store/6j6v9hw90swd84a1jzr207f4r6al2bc0-py3.11.patch?id=a7e1eca5533657ddd7e37c43e67e8126e3447258
patching file src/liblo.pyx
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
/nix/store/sfifx7g499n2xfvs5hzvw3mxinn0i17x-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py:261: UserWarning: Unknown distribution option: 'test_suite'
  warnings.warn(msg)
running bdist_wheel
running build
running build_ext
cythoning src/liblo.pyx to src/liblo.c
/nix/store/1h9jkn3m4nnpi1pg5i77czinqnzqrpa7-python3.12-cython-0.29.37.1/lib/python3.12/site-packages/Cython/Compiler/Main.py:369: FutureWarning: Cython directive 'language_level' not set, using 2 for now (Py2). This will change in a later release! File: /build/pyliblo-0.10.0/src/liblo.pxd
  tree = Parsing.p_module(s, pxd, full_module_name)
building 'liblo' extension
creating build/temp.linux-x86_64-cpython-312/src
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/6cr0spsvymmrp1hj5n0kbaxw55w1lqyp-libxcrypt-4.4.36/include -fPIC -I/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/include/python3.12 -c src/liblo.c -o build/temp.linux-x86_64-cpython-312/src/liblo.o -fno-strict-aliasing -Werror-implicit-function-declaration -Wfatal-errors
src/liblo.c: In function ‘__pyx_f_5liblo__msg_callback’:
src/liblo.c:4749:94: error: passing argument 1 of ‘lo_blob_dataptr’ from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 4749 |         __pyx_t_6 = __Pyx_PyBytes_FromCString(((unsigned char *)lo_blob_dataptr((__pyx_v_argv[__pyx_v_i])))); if (unlikely(!__pyx_t_6)) __PYX_ERR(0, 234, __pyx_L1_error)
      |                                                                                 ~~~~~~~~~~~~~^~~~~~~~~~~~
      |                                                                                              |
      |                                                                                              lo_arg *
src/liblo.c:831:78: note: in definition of macro ‘__Pyx_PyBytes_FromCString’
  831 | #define __Pyx_PyBytes_FromCString(s)   __Pyx_PyBytes_FromString((const char*)s)
      |                                                                              ^
compilation terminated due to -Wfatal-errors.
error: command '/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/gcc' failed with exit code 1
error: builder for '/nix/store/xkads06kzzcprgismkki9hhmm5lsbk2y-python3.12-pyliblo-0.10.0.drv' failed with exit code 1;
       last 25 log lines:
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing setuptoolsBuildPhase
       > /nix/store/sfifx7g499n2xfvs5hzvw3mxinn0i17x-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py:261: UserWarning: Unknown distribution option: 'test_suite'
       >   warnings.warn(msg)
       > running bdist_wheel
       > running build
       > running build_ext
       > cythoning src/liblo.pyx to src/liblo.c
       > /nix/store/1h9jkn3m4nnpi1pg5i77czinqnzqrpa7-python3.12-cython-0.29.37.1/lib/python3.12/site-packages/Cython/Compiler/Main.py:369: FutureWarning: Cython directive 'language_level' not set, using 2 for now (Py2). This will change in a later release! File: /build/pyliblo-0.10.0/src/liblo.pxd
       >   tree = Parsing.p_module(s, pxd, full_module_name)
       > building 'liblo' extension
       > creating build/temp.linux-x86_64-cpython-312/src
       > gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/6cr0spsvymmrp1hj5n0kbaxw55w1lqyp-libxcrypt-4.4.36/include -fPIC -I/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/include/python3.12 -c src/liblo.c -o build/temp.linux-x86_64-cpython-312/src/liblo.o -fno-strict-aliasing -Werror-implicit-function-declaration -Wfatal-errors
       > src/liblo.c: In function ‘__pyx_f_5liblo__msg_callback’:
       > src/liblo.c:4749:94: error: passing argument 1 of ‘lo_blob_dataptr’ from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
       >  4749 |         __pyx_t_6 = __Pyx_PyBytes_FromCString(((unsigned char *)lo_blob_dataptr((__pyx_v_argv[__pyx_v_i])))); if (unlikely(!__pyx_t_6)) __PYX_ERR(0, 234, __pyx_L1_error)
       >       |                                                                                 ~~~~~~~~~~~~~^~~~~~~~~~~~
       >       |                                                                                              |
       >       |                                                                                              lo_arg *
       > src/liblo.c:831:78: note: in definition of macro ‘__Pyx_PyBytes_FromCString’
       >   831 | #define __Pyx_PyBytes_FromCString(s)   __Pyx_PyBytes_FromString((const char*)s)
       >       |                                                                              ^
       > compilation terminated due to -Wfatal-errors.
       > error: command '/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/gcc' failed with exit code 1
       For full logs, run 'nix log /nix/store/xkads06kzzcprgismkki9hhmm5lsbk2y-python3.12-pyliblo-0.10.0.drv'.
</pre>

## Additional context

Carla also fails to build because of this lib.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 25.05 (Warbler), 25.05pre730187.0e82ab234249`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(neko): `"home-manager, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`

## Notify maintainers
@Sigmanificient @mweinelt @minijackson

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371025
