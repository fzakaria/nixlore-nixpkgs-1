From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gopass: 1.15.14 -> 1.15.15 with added updateScript
Date: Mon, 02 Dec 2024 03:21:00 +0000
Message-ID: <360950.c2510482094@nixpkgs.nixlore.dev>
In-Reply-To: <360950@nixpkgs.nixlore.dev>
References: <360950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360950#issuecomment-2510482094
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 360950`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- git-credential-gopass
- gopass
- gopass-hibp
- gopass-summon-provider

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- git-credential-gopass
- gopass
- gopass-hibp
- gopass-summon-provider

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- git-credential-gopass
- gopass
- gopass-hibp
- gopass-summon-provider

---

Failed in darwin

pr-360950/logs/gopass-x86_64-darwin.log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6aa55h0gjgqrq5d85r0sp9gx12v0kcx9-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./.
# github.com/kbinani/screenshot
vendor/github.com/kbinani/screenshot/darwin.go:9:10: fatal error: 'ScreenCaptureKit/ScreenCaptureKit.h' file not found
#include <ScreenCaptureKit/ScreenCaptureKit.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
```
Looks an known issue.

https://github.com/gopasspw/gopass/compare/v1.15.14...v1.15.15#diff-33ef32bf6c23acb95f5902d7097b7a1d5128ca061167ec0716715b0b9eeaa5f6R23
https://github.com/kbinani/screenshot/pull/24
https://github.com/NixOS/nixpkgs/pull/358760#discussion_r1858327365
