From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] buildDenoPackage: init
Date: Mon, 23 Jun 2025 13:09:05 +0000
Message-ID: <419255.patch.67d37ac94576@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255/commits/67d37ac94576c010a3140d2c16fd4d5b4f5a38fc
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: rorosen
---
 .../deno/build-deno-package/default.nix       | 165 +++
 .../deno/build-deno-package/hooks/default.nix |  31 +
 .../hooks/deno-build-hook.sh                  |  58 +
 .../hooks/deno-config-hook.sh                 | 101 ++
 .../hooks/deno-install-hook.sh                |  32 +
 .../builder-architecture.drawio.svg           |   4 +
 .../deno/fetch-deno-deps/default.nix          |  95 ++
 .../generic-fetcher-architecture-docs.md      | 151 +++
 .../deno/fetch-deno-deps/readme.md            | 589 +++++++++++
 .../fetch-deno-deps/scripts/deno/.gitignore   |   1 +
 .../fetch-deno-deps/scripts/deno/default.nix  |  40 +
 .../fetch-deno-deps/scripts/deno/deno.json    |   4 +
 .../scripts/deno/src/fetcher/fetch-default.ts | 138 +++
 .../scripts/deno/src/fetcher/fetch-https.ts   |  21 +
 .../scripts/deno/src/fetcher/fetch-jsr.ts     | 242 +++++
 .../scripts/deno/src/fetcher/fetch-npm.ts     | 134 +++
 .../deno/src/fetcher/single-fod-fetcher.ts    |  87 ++
 .../file-transformer/file-transformer-npm.ts  |  87 ++
 .../lockfile-transformer.ts                   | 198 ++++
 .../scripts/deno/src/types.d.ts               | 155 +++
 .../fetch-deno-deps/scripts/deno/src/utils.ts |  65 ++
 .../rust/file-transformer-vendor/.gitignore   |   1 +
 .../rust/file-transformer-vendor/Cargo.lock   | 987 ++++++++++++++++++
 .../rust/file-transformer-vendor/Cargo.toml   |  13 +
 .../rust/file-transformer-vendor/default.nix  |  20 +
 .../rust/file-transformer-vendor/src/main.rs  |  66 ++
 .../deno/fetch-deno-deps/shell.nix            |  13 +
 pkgs/top-level/all-packages.nix               |   6 +
 28 files changed, 3504 insertions(+)
 create mode 100644 pkgs/build-support/deno/build-deno-package/default.nix
 create mode 100644 pkgs/build-support/deno/build-deno-package/hooks/default.nix
 create mode 100644 pkgs/build-support/deno/build-deno-package/hooks/deno-build-hook.sh
 create mode 100644 pkgs/build-support/deno/build-deno-package/hooks/deno-config-hook.sh
 create mode 100644 pkgs/build-support/deno/build-deno-package/hooks/deno-install-hook.sh
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/builder-architecture.drawio.svg
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/default.nix
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/generic-fetcher-architecture-docs.md
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/readme.md
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/.gitignore
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/default.nix
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/deno.json
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-transformer/file-transformer-npm.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-transformer-vendor/.gitignore
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-transformer-vendor/Cargo.lock
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-transformer-vendor/Cargo.toml
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-transformer-vendor/default.nix
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-transformer-vendor/src/main.rs
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/shell.nix

[nixlore: this patch is 1096552 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/build-support/deno/build-deno-package/default.nix b/pkgs/build-support/deno/build-deno-package/default.nix
diff --git a/pkgs/build-support/deno/build-deno-package/hooks/default.nix b/pkgs/build-support/deno/build-deno-package/hooks/default.nix
diff --git a/pkgs/build-support/deno/build-deno-package/hooks/deno-build-hook.sh b/pkgs/build-support/deno/build-deno-package/hooks/deno-build-hook.sh
diff --git a/pkgs/build-support/deno/build-deno-package/hooks/deno-config-hook.sh b/pkgs/build-support/deno/build-deno-package/hooks/deno-config-hook.sh
diff --git a/pkgs/build-support/deno/build-deno-package/hooks/deno-install-hook.sh b/pkgs/build-support/deno/build-deno-package/hooks/deno-install-hook.sh
diff --git a/pkgs/build-support/deno/fetch-deno-deps/builder-architecture.drawio.svg b/pkgs/build-support/deno/fetch-deno-deps/builder-architecture.drawio.svg
diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
diff --git a/pkgs/build-support/deno/fetch-deno-deps/generic-fetcher-architecture-docs.md b/pkgs/build-support/deno/fetch-deno-deps/generic-fetcher-architecture-docs.md
diff --git a/pkgs/build-support/deno/fetch-deno-deps/readme.md b/pkgs/build-support/deno/fetch-deno-deps/readme.md
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/.gitignore b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/.gitignore
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/default.nix b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/default.nix
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/deno.json b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/deno.json
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-default.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-https.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-jsr.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/fetch-npm.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-transformer/file-transformer-npm.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/file-transformer/file-transformer-npm.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/utils.ts
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-transformer-vendor/.gitignore b/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-transformer-vendor/.gitignore
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-transformer-vendor/Cargo.lock b/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-transformer-vendor/Cargo.lock
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-transformer-vendor/Cargo.toml b/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-transformer-vendor/Cargo.toml
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-transformer-vendor/default.nix b/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-transformer-vendor/default.nix
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-transformer-vendor/src/main.rs b/pkgs/build-support/deno/fetch-deno-deps/scripts/rust/file-transformer-vendor/src/main.rs
diff --git a/pkgs/build-support/deno/fetch-deno-deps/shell.nix b/pkgs/build-support/deno/fetch-deno-deps/shell.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/67d37ac94576c010a3140d2c16fd4d5b4f5a38fc.patch
