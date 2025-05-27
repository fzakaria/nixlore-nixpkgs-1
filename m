From: "timblaktu" <timblaktu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Added fetchTags feature to fetchgit
Date: Tue, 27 May 2025 23:12:57 +0000
Message-ID: <411561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411561
X-GitHub-Login: timblaktu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a fetchTags parameter to fetchgit that ensures all tags
are fetched from the remote repository. Tags are sometimes required in projects, e.g. ones that call 'git describe', and since the nix store is read-only by design, it is not possible to git fetch --tags at activation- or run-time without horrendous violations of this principle. This feature may have been possible by specifying a postFetch option including calling git fetch --tags, however doing so obfuscates the solution to this very real problem, and does nothing to improve the usability of nix.

Explicit support for fetching tags should be a first class citizen just like fetching other refs.

The parameter works by running 'git fetch origin refs/tags/*:refs/tags/*'
after the main fetch operation, ensuring all tags are available.

- fetchTags defaults to false, ensuring backwards compatibility and imposing no performance on those who do not use it
- fetchTags implies leaveDotGit, and follows the same pattern as deepClone
- Added proper validation and error handling
- Updated relevant documentation and test cases
- Fixes issues with ESP-IDF and similar packages that need git tags
  for version detection during build or runtime.

## Things done

Tested on x86_64, nix 25.11, and [this branch of my nix config repo](https://github.com/timblaktu/nixcfg/tree/thinky-nixos), which integrates and uses this PR source fork/branch in the context of [this corresponding branch/fork of the nixpkgs-esp-dev repo](https://github.com/timblaktu/nixpkgs-esp-dev/tree/c5), where I stumbled into this and other rakes trying to set up an esp32 dev env. This was my first foray this deep into nix packaging and process, and I learned a lot and hope to contribute more in the future.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/411561
base-commit: 55e3b0681af2af29e4ab93a24c76cd9104551a3b
