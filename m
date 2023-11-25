From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: turbo
Date: Sat, 25 Nov 2023 18:55:21 +0000
Message-ID: <269963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269963
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *turbo*

### Build log

```
error: builder for '/nix/store/m8pmv8li0nshcyvrf6r11qrw1myh8mry-go-turbo-1.10.13.drv' failed with exit code 1;
       last 10 log lines:
       > building
       > make protoc
       > make[1]: Entering directory '/build/source/cli'
       > protoc --go_out=. --go_opt=paths=source_relative \
       >   --go-grpc_out=. --go-grpc_opt=paths=source_relative \
       >  internal/turbodprotocol/turbod.proto
       > make[1]: Leaving directory '/build/source/cli'
       > Building subPackage ./cmd/turbo
       > # github.com/vercel/turbo/cli/internal/ffi
       > internal/ffi/ffi.go:68:9: cannot define new methods on non-local type C.Buffer
       For full logs, run 'nix log /nix/store/m8pmv8li0nshcyvrf6r11qrw1myh8mry-go-turbo-1.10.13.drv'.
error: 1 dependencies of derivation '/nix/store/6vkapfqwhnisiws55mgh2jmi9rkib9i4-turbo-1.10.13.drv' failed to build
```

### Additional context

-

### Notify maintainers

@dlip

### Metadata

using flakes only, with nixpkgs locked to:

```json
      "locked": {
        "lastModified": 1699436246,
        "narHash": "sha256-RvYt1hRWAbBIT/QApyztv/u0eoJuq59fSGtohZhktT0=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "7a1f927eea31dcc5f224557641a70724d3908c06",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "master",
        "repo": "nixpkgs",
        "type": "github"
      }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269963
