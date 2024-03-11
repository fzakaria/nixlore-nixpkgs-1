From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bugfix/applications/audio/seq24: no longer crashes when opening an midi-editor window
Date: Mon, 11 Mar 2024 10:17:38 +0000
Message-ID: <294941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294941
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The changes apply to seq24, an awesome groovebox-style midisequencer at [applications/audio/seq24](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/applications/audio/seq24/default.nix#L18) which currently hangs forever when opening a midi-editor (nixos 22.11)

The old patch `mutex_no_nameclash.patch` compiles it, but does not seem to work (it crashes/freezes seq24).
To fix this, the following patch has been borrowed from [our friends at debian](https://salsa.debian.org/multimedia-team/seq24/-/blob/master/debian/patches/01-mutex.patch?ref_type=heads)
This patch replaced the custom mutex with a native mutex: everything works now.

## Things done

- Built on platform(s)
  - [X] x86_64-linux
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/294941
base-commit: 2a187fdcc55fa1726f92e3fa56aaab33d3711211
