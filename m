From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: droidcam-obs
Date: Sun, 16 Feb 2025 08:21:00 +0000
Message-ID: <382509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382509
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build obs with `droidcam-obs` plugin.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/290045021

### Relevant log output
```console
nix log /nix/store/bm38nwcg3h7svs37naik5ly5ypgf3kry-droidcam-obs-2.0.2.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/bm38nwcg3h7svs37naik5ly5ypgf3kry-droidcam-obs-2.0.2.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/xk38hynywf0g4qj3sx6f4yzxmhdk2cig-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation droidcam-obs-2.0.2: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file './linux/linux.mk')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ALLOW_STATIC=no 
JPEG_DIR=/nix/store/r6l7p1j1fl4syzcxi7qchph2s7n0bgx6-libjpeg-turbo-3.0.4-dev JPEG_LIB=/nix/store/r8wi7x5qmr3ld2jj4bqk11gwf585z10a-libjpeg-turbo-3.0.4/lib 
IMOBILEDEV_DIR=/nix/store/xchjvcq36raffwi7697iz39zmqm7mbfy-libimobiledevice-1.3.0-unstable-2024-05-20
g++ -std=c++17 -Wall -fPIC -Isrc/ -I/nix/store/xchjvcq36raffwi7697iz39zmqm7mbfy-libimobiledevice-1.3.0-unstable-2024-05-20/include 
-I/nix/store/r6l7p1j1fl4syzcxi7qchph2s7n0bgx6-libjpeg-turbo-3.0.4-dev/include -I/nix/store/hdgkfddym117iib1w67dxayr54kp7b1s-ffmpeg-7.1-bin/include 
-I/nix/store/x3j22pk5yhh140s675bca798nb0qii20-obs-studio-31.0.1/include/obs -L/nix/store/r8wi7x5qmr3ld2jj4bqk11gwf585z10a-libjpeg-turbo-3.0.4/lib 
-L/nix/store/xchjvcq36raffwi7697iz39zmqm7mbfy-libimobiledevice-1.3.0-unstable-2024-05-20/lib -lturbojpeg -limobiledevice-1.0 -lobs -shared src/device_discovery.cc 
src/ffmpeg_decode.cc src/mdns_discovery.cc src/mjpeg_decode.cc src/net.cc src/plugin.cc src/proxy.cc src/sys/unix/cmd.cc  -o build/droidcam-obs.so
src/ffmpeg_decode.cc:21:10: fatal error: obs-ffmpeg-compat.h: No such file or directory
   21 | #include <obs-ffmpeg-compat.h>
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
src/mdns_discovery.cc: In function 'int query_callback(int, const sockaddr*, size_t, mdns_entry_type_t, uint16_t, uint16_t, uint16_t, uint32_t, const void*, size_t, 
size_t, size_t, size_t, size_t, void*)':
src/mdns_discovery.cc:109:32: warning: 'in_addr' may be used uninitialized [-Wmaybe-uninitialized]
  109 |     fromaddrstr.str = inet_ntop(from->sa_family, in_addr, addrbuffer, (socklen_t)addrlen);
      |                       ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/mdns_discovery.cc:89:11: note: 'in_addr' was declared here
   89 |     void *in_addr;
      |           ^~~~~~~
make: *** [Makefile:42: build/droidcam-obs.so] Error 1
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.2-Veil, NixOS, 25.05 (Warbler), 25.05.20250212.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, Nix alternative) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/xpciy4cpwxny54ijyag2zr4j3dsb915s-lix-2.91.1/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/wbwmnb9qcdbqqgav20pi72wabxnzpf19-source`

### Notify maintainers

@ulrikstrid
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/382509
