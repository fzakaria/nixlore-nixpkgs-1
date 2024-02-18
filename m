From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Reapply "openobserve: 0.7.2 -> 0.8.1"
Date: Sun, 18 Feb 2024 13:24:49 +0000
Message-ID: <289751.patch.f90974b6576f@nixpkgs.nixlore.dev>
In-Reply-To: <289751@nixpkgs.nixlore.dev>
References: <289751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289751/commits/f90974b6576fc9690bca29456f358ed8d0509d70
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ac637ef21ecc2f0a1a0987fe9ce1d7f0d7f42fca.

The original PR (https://github.com/NixOS/nixpkgs/pull/289522) broke the
`pkgs/by-name` check on master,
so it was reverted in https://github.com/NixOS/nixpkgs/pull/289655.

This reapplies the original commits and makes sure that the
`pkgs/by-name` check works by moving it out of `pkgs/by-name`.
---
 pkgs/by-name/op/openobserve/Cargo.lock        | 8238 ----------------
 pkgs/by-name/op/openobserve/build.rs.patch    |   29 -
 pkgs/by-name/op/openobserve/package.nix       |  139 -
 .../servers/monitoring/openobserve/Cargo.lock | 8491 +++++++++++++++++
 .../monitoring/openobserve/build.rs.patch     |   29 +
 .../monitoring/openobserve/default.nix        |  147 +
 pkgs/top-level/all-packages.nix               |    4 +
 7 files changed, 8671 insertions(+), 8406 deletions(-)
 delete mode 100644 pkgs/by-name/op/openobserve/Cargo.lock
 delete mode 100644 pkgs/by-name/op/openobserve/build.rs.patch
 delete mode 100644 pkgs/by-name/op/openobserve/package.nix
 create mode 100644 pkgs/servers/monitoring/openobserve/Cargo.lock
 create mode 100644 pkgs/servers/monitoring/openobserve/build.rs.patch
 create mode 100644 pkgs/servers/monitoring/openobserve/default.nix

[nixlore: this patch is 426250 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/op/openobserve/Cargo.lock b/pkgs/by-name/op/openobserve/Cargo.lock
diff --git a/pkgs/by-name/op/openobserve/build.rs.patch b/pkgs/by-name/op/openobserve/build.rs.patch
diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
diff --git a/pkgs/servers/monitoring/openobserve/Cargo.lock b/pkgs/servers/monitoring/openobserve/Cargo.lock
diff --git a/pkgs/servers/monitoring/openobserve/build.rs.patch b/pkgs/servers/monitoring/openobserve/build.rs.patch
diff --git a/pkgs/servers/monitoring/openobserve/default.nix b/pkgs/servers/monitoring/openobserve/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f90974b6576fc9690bca29456f358ed8d0509d70.patch
