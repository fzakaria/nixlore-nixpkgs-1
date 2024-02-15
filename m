From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildBazelPackage: fetchAttrs: ${name}-deps.tar.gz is platform-dependent
Date: Thu, 15 Feb 2024 11:14:30 +0000
Message-ID: <289016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289016
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Related to https://github.com/NixOS/nixpkgs/issues/289015 and https://github.com/NixOS/nixpkgs/issues/224446, `buildBazelPackage` currently fetches only the current platform's/current configuration's vendored dependencies. This leads to expressions like this: https://github.com/NixOS/nixpkgs/blob/4f1af5ac1691dc40c78a12a2279d2a368a508ac1/pkgs/development/python-modules/tensorflow/default.nix#L420-L429

Consider if it's possible to fetch dependencies in (1) a platform-agnostic way, and (2) configuration (in case of tensorflow: cpu, cuda, rocm) agnostic way

CC  @NixOS/bazel @zeuner @layus @aaronmondal @NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289016
