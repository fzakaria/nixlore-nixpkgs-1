From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove orphaned Cargo.lock files
Date: Mon, 03 Mar 2025 03:42:31 +0000
Message-ID: <386580.patch.aeaabd5b12c1@nixpkgs.nixlore.dev>
In-Reply-To: <386580@nixpkgs.nixlore.dev>
References: <386580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386580/commits/aeaabd5b12c199e34dbfc0391639c3d4defba736
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

located with

   rg ' cargoHash ' pkgs/ -tnix -l | xargs grep  '/Cargo.lock'  -L | rev | cut -d/ -f2- | rev | xe -s 'fd ^Cargo\\\.lock$ "$1" --max-depth 1'
---
 pkgs/by-name/ae/aerogramme/Cargo.lock         | 4294 --------
 pkgs/by-name/fi/firecracker/Cargo.lock        | 1768 ----
 pkgs/by-name/sc/scryer-prolog/Cargo.lock      | 3058 ------
 pkgs/by-name/si/sirula/Cargo.lock             |  966 --
 .../xd/xdg-desktop-portal-cosmic/Cargo.lock   | 8240 ----------------
 pkgs/tools/misc/tremor-rs/Cargo.lock          | 8618 -----------------
 6 files changed, 26944 deletions(-)
 delete mode 100644 pkgs/by-name/ae/aerogramme/Cargo.lock
 delete mode 100644 pkgs/by-name/fi/firecracker/Cargo.lock
 delete mode 100644 pkgs/by-name/sc/scryer-prolog/Cargo.lock
 delete mode 100644 pkgs/by-name/si/sirula/Cargo.lock
 delete mode 100644 pkgs/by-name/xd/xdg-desktop-portal-cosmic/Cargo.lock
 delete mode 100644 pkgs/tools/misc/tremor-rs/Cargo.lock

[nixlore: this patch is 681487 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ae/aerogramme/Cargo.lock b/pkgs/by-name/ae/aerogramme/Cargo.lock
diff --git a/pkgs/by-name/fi/firecracker/Cargo.lock b/pkgs/by-name/fi/firecracker/Cargo.lock
diff --git a/pkgs/by-name/sc/scryer-prolog/Cargo.lock b/pkgs/by-name/sc/scryer-prolog/Cargo.lock
diff --git a/pkgs/by-name/si/sirula/Cargo.lock b/pkgs/by-name/si/sirula/Cargo.lock
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/Cargo.lock b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/Cargo.lock
diff --git a/pkgs/tools/misc/tremor-rs/Cargo.lock b/pkgs/tools/misc/tremor-rs/Cargo.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/aeaabd5b12c199e34dbfc0391639c3d4defba736.patch
