From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: [darwin] python3.12-curl-cffi-0.7.1.drv
Date: Mon, 29 Jul 2024 10:48:38 +0000
Message-ID: <330839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330839
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

0. Run MacOS / Darwin
1. Run `nix flake update`
2. ﻿Run `darwin-rebuild switch --flake .`

### Build log

Here's the part that errors out:
```nix
error: builder for '/nix/store/37qyknpbxhhkvn2n85vkpjzyflk7qd3l-python3.12-curl-cffi-0.7.1.drv' failed with exit code 137;
       last 10 log lines:
       > calling 'postFixup' function hook '_makeSymlinksRelativeInAllOutputs'
       > calling 'postFixup' function hook '_multioutPropagateDev'
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: curl_cffi
       > /nix/store/xbnb1944q4bg3blhv17fgwr7cx4f0x46-python-imports-check-hook.sh/nix-support/setup-hook: line 15: 71823 Killed: 9               /nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4/bin/python3.12 -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ["pythonImportsCheck"].split()))'
       For full logs, run 'nix log /nix/store/37qyknpbxhhkvn2n85vkpjzyflk7qd3l-python3.12-curl-cffi-0.7.1.drv'.
error: 1 dependencies of derivation '/nix/store/zlrr7qlg6j82kg9f4syjhnwdma8hlp2f-yt-dlp-2024.7.25.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l3c2lc8p374968lnb28frsfwpxhbzw2n-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v06gkwgiw41i4n9c319j0mmai72iarg3-darwin-system-24.11.20240728.038fb46+darwin4.0413754.drv' failed to build
```
### Additional context

N/A - this was a regular system rebuild.

### Notify maintainers

@chuangzhu
@r-ryantm

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

these 12 paths will be fetched (0.81 MiB download, 11.29 MiB unpacked):
  /nix/store/18fccp44v47b1pr7g7yjmbsf7wld1hbv-adv_cmds-119-locale
  /nix/store/04w1mgkhawycg64s4q3n8mkcvma5ppx0-apple-framework-CoreFoundation-11.0.0
  /nix/store/gw9ps4037al7ccccb7yq8hfapmp6xq8z-bzip2-1.0.8-bin
  /nix/store/s886gz4z355r8zw9hvp8x3vngh4m267p-ed-1.20.2
  /nix/store/cnb7qaqj61vldzk88hcc8fhwad4ifn0x-file-5.45
  /nix/store/hbsgsww2qiaa6b6gjffnvqc0w419wc4h-gnu-config-2024-01-01
  /nix/store/c4301v1sjrp1779626h44pl91jbnpn5r-gnumake-4.4.1
  /nix/store/jis2zvqwsjr7c9i4n48avrqfjcqki9hr-patch-2.7.6
  /nix/store/gwkch2vkywxcdxy4wjvim78ffcrh7zfy-sdkroot-11.0
  /nix/store/89ghmy7qxyggz4sycc9qr1klinmrlgbx-stdenv-darwin
  /nix/store/sjjp9j2nfl66rl19d5mbh0xajfanlall-update-autotools-gnu-config-scripts-hook
  /nix/store/2ix8n2873iib59yp7is3grmrmlx8sv2p-xz-5.6.2-bin
copying path '/nix/store/18fccp44v47b1pr7g7yjmbsf7wld1hbv-adv_cmds-119-locale' from 'https://cache.nixos.org'...
copying path '/nix/store/c4301v1sjrp1779626h44pl91jbnpn5r-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/gwkch2vkywxcdxy4wjvim78ffcrh7zfy-sdkroot-11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/04w1mgkhawycg64s4q3n8mkcvma5ppx0-apple-framework-CoreFoundation-11.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/gw9ps4037al7ccccb7yq8hfapmp6xq8z-bzip2-1.0.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/cnb7qaqj61vldzk88hcc8fhwad4ifn0x-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/2ix8n2873iib59yp7is3grmrmlx8sv2p-xz-5.6.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/s886gz4z355r8zw9hvp8x3vngh4m267p-ed-1.20.2' from 'https://cache.nixos.org'...
copying path '/nix/store/hbsgsww2qiaa6b6gjffnvqc0w419wc4h-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/sjjp9j2nfl66rl19d5mbh0xajfanlall-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/jis2zvqwsjr7c9i4n48avrqfjcqki9hr-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/89ghmy7qxyggz4sycc9qr1klinmrlgbx-stdenv-darwin' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```
---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330839
