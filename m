From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildBazelPackage: make dependency injection possible
Date: Thu, 15 Feb 2024 11:08:05 +0000
Message-ID: <289015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289015
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

From what I see, the way we package jaxlib and tensorflow is unsustainable. One of the symptoms is the deeply nested conditional expressions for the hashes of the vendored dependencies (`fetchAttrs`). Besides, `fetchAttrs` is potentially a bootstrap, package set consistency, and security issue.

Consider if it's feasible to automatically generate something like "bazel repositories" that ingest pkg-config/cmake exports from `buildInputs`, and if it's possible to substitute bazel's "source builds" of the vendored dependencies with the ingested targets in a generic manner

Possibly a relevant discussion upstream, limited to bzlmod: https://github.com/bazelbuild/bazel/discussions/20581

CC  @NixOS/bazel @zeuner @layus @aaronmondal @NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289015
