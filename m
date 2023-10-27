From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS build failure - python3.11-keyutils-0.6
Date: Fri, 27 Oct 2023 20:38:13 +0000
Message-ID: <263845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263845
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Update nix flake
2. Update system

### Build log
```
➤ nix flake update                                                                                                           git:main*
warning: Git tree '/mnt/HDD/General/Nextcloud/Documents/_Projects/2023/nixos' is dirty
warning: updating lock file '/mnt/HDD/General/Nextcloud/Documents/_Projects/2023/nixos/flake.lock':
• Updated input 'erosanix':
    'github:emmanuelrosa/erosanix/1f7b4153603b64db0b1110052b0b8e80e6264631' (2023-10-19)
  → 'github:emmanuelrosa/erosanix/85ef3f524b8fbb5d83034d99758a561b928ce863' (2023-10-25)
• Updated input 'home-manager':
    'github:nix-community/home-manager/ae631b0b20f06f7d239d160723d228891ddb2fe0' (2023-10-20)
  → 'github:nix-community/home-manager/1369d2cefb6f128c30e42fabcdebbacc07e18b3f' (2023-10-27)
• Updated input 'nixos-hardware':
    'github:NixOS/nixos-hardware/72d53d51704295f1645d20384cd13aecc182f624' (2023-10-19)
  → 'github:NixOS/nixos-hardware/80d98a7d55c6e27954a166cb583a41325e9512d7' (2023-10-23)
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/7c9cc5a6e5d38010801741ac830a3f8fd667a7a0' (2023-10-19)
  → 'github:NixOS/nixpkgs/8efd5d1e283604f75a808a20e6cde0ef313d07d4' (2023-10-24)
• Updated input 'nur':
    'github:nix-community/NUR/70ee6e93df6f6f5a59f4f6d1ed8dfa6fe371d3a4' (2023-10-21)
  → 'github:nix-community/NUR/60aa3c58ff1de876a6e00e9129415298dc7dd3b9' (2023-10-27)
• Updated input 'stylix':
    'github:danth/stylix/b2f73724d11868d020207fb87fb2d9c3ae96976d' (2023-10-19)
  → 'github:danth/stylix/91e46dec675ec37fd3f9745754d10bb7e392db98' (2023-10-23)
nixos ➤ nix flake update                                                                                                         git:main*
warning: Git tree '/mnt/HDD/General/Nextcloud/Documents/_Projects/2023/nixos' is dirty
warning: updating lock file '/mnt/HDD/General/Nextcloud/Documents/_Projects/2023/nixos/flake.lock':
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/8efd5d1e283604f75a808a20e6cde0ef313d07d4' (2023-10-24)
  → 'github:NixOS/nixpkgs/63678e9f3d3afecfeafa0acead6239cdb447574c' (2023-10-26)
• Updated input 'nur':
    'github:nix-community/NUR/60aa3c58ff1de876a6e00e9129415298dc7dd3b9' (2023-10-27)
  → 'github:nix-community/NUR/8fceb8a24c6494d03dc909cb55a6f9f0fd086b00' (2023-10-27)
warning: Git tree '/mnt/HDD/General/Nextcloud/Documents/_Projects/2023/nixos' is dirty
nixos ➤ sudo nixos-rebuild switch --flake ./                                                                                     git:main*
[sudo] password for casual:
warning: Git tree '/mnt/HDD/General/Nextcloud/Documents/_Projects/2023/nixos' is dirty
building the system configuration...
warning: Git tree '/mnt/HDD/General/Nextcloud/Documents/_Projects/2023/nixos' is dirty
trace: warning: optionsDocBook is deprecated since 23.11 and will be removed in 24.05
trace: warning: optionsDocBook is deprecated since 23.11 and will be removed in 24.05
trace: warning: optionsDocBook is deprecated since 23.11 and will be removed in 24.05
trace: warning: casual profile: The option `programs.zsh.enableSyntaxHighlighting' defined in `/nix/store/kjb3b400l2khi9b3lya2z02ssnhakzfz-source/casual/zsh.nix' has been renamed to `programs.zsh.syntaxHighlighting.enable'.
error: builder for '/nix/store/dglpy0yhqhvl8r28mn49z8fjb860g3iz-python3.11-keyutils-0.6.drv' failed with exit code 1;
       last 10 log lines:
       > building 'keyutils._keyutils' extension
       > creating build/temp.linux-x86_64-cpython-311
       > creating build/temp.linux-x86_64-cpython-311/keyutils
       > gcc -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/pgvy92m2rk4sw656nzsrz9lixarkw8z1-libxcrypt-4.4.36/include -fPIC -I/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/include/python3.11 -c keyutils/_keyutils.c -o build/temp.linux-x86_64-cpython-311/keyutils/_keyutils.o
       > keyutils/_keyutils.c:196:12: fatal error: longintrepr.h: No such file or directory
       >   196 |   #include "longintrepr.h"
       >       |            ^~~~~~~~~~~~~~~
       > compilation terminated.
       > error: command '/nix/store/zlzz2z48s7ry0hkl55xiqp5a73b4mzrg-gcc-wrapper-12.3.0/bin/gcc' failed with exit code 1
       > /nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/dglpy0yhqhvl8r28mn49z8fjb860g3iz-python3.11-keyutils-0.6.drv'.
error: 1 dependencies of derivation '/nix/store/yicnssbkb5cb97s6k9vmrby15jfg5cx7-udiskie-2.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fwkgqgvwhkrx3sr6xdymg39d780rrkjr-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g1674asyj6klw3cl9pfd257p8543gnr2-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w53kzklm8w8dsla7j2ndffzfkp0rd5ig-unit-home-manager-casual.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fx2x5ac1bfgncnjvvc1gk0q5vgik6rly-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z4nzgsfmbkvdjzcjmhxhzdkqzjynqywy-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d91qn05nsl2cpn16xgrfscdw34p12bip-nixos-system-Casual-PC-23.11.20231026.63678e9.drv' failed to build
nixos ➤ nix log /nix/store/dglpy0yhqhvl8r28mn49z8fjb860g3iz-python3.11-keyutils-0.6.drv   
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/dxc4n5ln8sm8rm6hpkjxgzfd3c6fi0wz-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib.linux-x86_64-cpython-311
creating build/lib.linux-x86_64-cpython-311/keyutils
copying keyutils/__init__.py -> build/lib.linux-x86_64-cpython-311/keyutils
running build_ext
building 'keyutils._keyutils' extension
creating build/temp.linux-x86_64-cpython-311
creating build/temp.linux-x86_64-cpython-311/keyutils
gcc -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/pgvy92m2rk4sw656nzsrz9lixarkw8z1-libxcrypt-4.4.36/include -fPIC -I/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/include/python3.11 -c keyutils/_keyutils.c -o build/temp.linux-x86_64-cpython-311/keyutils/_keyutils.o
keyutils/_keyutils.c:196:12: fatal error: longintrepr.h: No such file or directory
  196 |   #include "longintrepr.h"
      |            ^~~~~~~~~~~~~~~
compilation terminated.
error: command '/nix/store/zlzz2z48s7ry0hkl55xiqp5a73b4mzrg-gcc-wrapper-12.3.0/bin/gcc' failed with exit code 1
/nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
(END)

```
### Additional context

### Notify maintainers

@primeos

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/wfsbr2vjijkr5nax29y83vizz36ym34a-nix-info
copying path '/nix/store/wfsbr2vjijkr5nax29y83vizz36ym34a-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7-zen2, NixOS, 23.11 (Tapir), 23.11.20231019.7c9cc5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos-23.05, nixpkgs"`
 - channels(casual): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263845
