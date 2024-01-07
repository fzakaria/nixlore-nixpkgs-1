From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] xsimd: disable on PowerPC (no Altivec, build fails)
Date: Sun, 07 Jan 2024 23:37:46 +0000
Message-ID: <279475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279475
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

xsimd does not support PowerPC SIMD primitives (Altivec).  Also, the build fails badly on PowerPC.  This commit adds `isPower` to `meta.badPlatforms` and then uses `lib.availableOn` to omit `xsimd` as a dependency from builds of `scipy` and `pythran`.

This PR is necessary in order to build anything downstream of `scipy` on powerpc64le.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] powerpc64le-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/279475
base-commit: 40830f825335d4f5400a5337e9139fe43113a69e
