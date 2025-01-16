From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get better content addressed store support into OCI image spec
Date: Thu, 16 Jan 2025 11:57:49 +0000
Message-ID: <374288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374288
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCI image concepts tend to work reasonably well as a store for Nix-built software, but we are running into limitations:
- 256 layer limit
- some backends do not store layers individually

Both of these follow from `docker build`'s conceptual reliance on overlays, and by using OCI blobs as layers, we inherit these limitations for store paths.
Fortunately, store paths do not require overlay semantics, so an extension of the image spec could resolve these issues, and enable other non-Nix use cases in the process.

Concretely what I'm thinking of is to extend the [OCI image spec] so that as a sibling to the `layers` property, it supports `mounts`, which are handled after the layers have been merged, by mounting layer blobs at the intended locations in the root file system.
```
layers: [
  blob1
  blob2
],
mounts: [
  { "path": "/nix/store/...-foo": {
    readOnly: true,
    blob: blob3
  } }
]
```
Backends could implement this by merging the layers as usual (in whichever way, as usual), and then doing the same for the mounts.

Things that need to be done
- prototype implementation, docker/podman?
- are the names and schema consistent with existing OCI conventions?
- detailed proposal
- work with OCI folks

Don't make it Nix-specific, because it isn't.
All content-addressed stores (or similar) can be translated to mounts, and bypass the limitations of overlays and storage backends.

I don't believe this is an original idea, but I don't know who to credit.
My purpose for this issue is to promote the idea and serve as a crystallization point for those who are interested to get involved with this. (Personally I'm only tangentially involved with container stuff)

### Other, discarded alternatives

- **Alternate storage backend**: by implementing a custom backend, a specific content-addressed store could be leveraged. This would perhaps be difficult to exploit by the wider OCI ecosystem, which can't make assumptions about backends.
- **Alternate volume backend**: seems feasible, but also creates a dependency on an external store which isn't the store of OCI blobs/layers
- **Container bind mounts**: widely supported, but requires a prepared host, defeating OCI images' distributability

### Related

- https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-2594001191

[OCI image spec]: https://github.com/opencontainers/image-spec/blob/main/manifest.md

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374288
