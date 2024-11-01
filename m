From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.openusd
Date: Fri, 01 Nov 2024 13:34:53 +0000
Message-ID: <352873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352873
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *blender* (depends on openusd) on nixos-unstable-small @ 4a2b762c43544df34ea3aecc38b35834d933c01d

### Build log
```
❯ nix log /nix/store/kwq8p25b3hawxphw8lk8n03l1g2mqnmf-python3.11-openusd-24.08.drv^*
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/zqbvz2p4pa6gc02lbl71iplz3ms4hm6c-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/third_party/renderman-26/shaders/UsdPreviewSurfaceParameters.osl
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/h7mfxr5blh225jw03npl1n8h4j48xq5c-port-to-embree-4.patch
patching file cmake/modules/FindEmbree.cmake
Hunk #1 succeeded at 20 (offset -17 lines).
Hunk #2 succeeded at 39 (offset -17 lines).
Hunk #3 succeeded at 47 (offset -17 lines).
patching file pxr/imaging/plugin/hdEmbree/context.h
Hunk #1 succeeded at 14 (offset -17 lines).
patching file pxr/imaging/plugin/hdEmbree/mesh.cpp
Hunk #1 succeeded at 203 (offset -17 lines).
patching file pxr/imaging/plugin/hdEmbree/mesh.h
Hunk #1 succeeded at 15 (offset -17 lines).
patching file pxr/imaging/plugin/hdEmbree/meshSamplers.h
Hunk #1 succeeded at 12 (offset -17 lines).
patching file pxr/imaging/plugin/hdEmbree/pch.h
Hunk #1 FAILED at 151.
1 out of 1 hunk FAILED -- saving rejects to file pxr/imaging/plugin/hdEmbree/pch.h.rej
patching file pxr/imaging/plugin/hdEmbree/renderDelegate.h
Hunk #1 succeeded at 14 (offset -17 lines).
patching file pxr/imaging/plugin/hdEmbree/renderParam.h
Hunk #1 succeeded at 11 (offset -17 lines).
patching file pxr/imaging/plugin/hdEmbree/renderer.cpp
Hunk #1 succeeded at 636 (offset -14 lines).
Hunk #2 succeeded at 976 (offset -14 lines).
patching file pxr/imaging/plugin/hdEmbree/renderer.h
Hunk #1 succeeded at 15 (offset -17 lines).
patching file pxr/imaging/plugin/hdEmbree/testenv/testHdEmbree.cpp
Hunk #1 succeeded at 23 (offset -17 lines).
```
### Additional context

Add any other context about the problem here.

after looking into the blender derivation i'm not sure why it uses the 3.11 version in the first place

### Notify maintainers

@ShaddyDC

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5-cachyos, NixOS, 24.11 (Vicuna), 24.11.20241029.807e915`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/m68ikm8045fj7ys7qvgr608z9l70hh1k-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352873
