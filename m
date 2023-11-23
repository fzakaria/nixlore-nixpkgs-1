From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libgbm should be impure
Date: Thu, 23 Nov 2023 10:24:03 +0000
Message-ID: <269419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269419
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, libgbm (a component of mesa) is linked into applications like any other library.
Last year, mesa stopped working properly with libgbm versions other than the one produced by the same version of mesa.
This is an issue because our mesa drivers are loaded impurely (from `/run/opengl-driver`) while libgbm is not, causing a mismatch.

This issue prevents a commonly thought to be supported use-case of running apps from a channel different to your system's channel (i.e. system from nixos-23.05, app foo from nixos-unstable) from working as it quite honestly should.

To fix that, we need to place and load libgbm from `/run/opengl-driver`.

Alternatively, we could ask the mesa people to support differing libgbm versions but that's a hard sell given that we're the only distro that might run into this issue.

Alternatively, alternatively, we could make mesa pure but that might not be desirable because you couldn't run older applications on newer hardware that wasn't supported at the time then anymore. Arguably though, that isn't the case right now either.

cc @K900

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269419
