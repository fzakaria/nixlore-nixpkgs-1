From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: migrate FODs to outputHashMode = "recursive"
Date: Mon, 15 Jan 2024 16:59:54 +0000
Message-ID: <281175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281175
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Pros of using `fetchurl`
- These are the same hashes as published in the manifests by nvidia
- Cheap to store an individual `.tar.xz` (compared to storing the same content unpacked)

Cons of fetchurl:
- Hashes the container, not the content
  - Conceptually useless
  - If e.g. nvidia publishes the same content twice under different names or with different timestamps in the archive, we have to do a mass rebuild
- Zero perspective for deduplication: no savings from nix store's hardlinking, no savings from the prospective content-defined chunking in the tvix-store

## Proposed implementation

The correct implementation is `__contentAddressed = true`, but I'm thinking maybe we could have two layers of FODs: one spawned from nvidia's jsons and fetchurling the tars, and the other unpacking the tars but fixing the "recursive" hash. Does that sound too stupid or over-engineered?

CC @NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281175
