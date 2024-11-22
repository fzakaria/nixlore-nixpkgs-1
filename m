From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] scx: refactor derivation
Date: Fri, 22 Nov 2024 14:31:33 +0000
Message-ID: <358154.patch.b284c986f129@nixpkgs.nixlore.dev>
In-Reply-To: <358154@nixpkgs.nixlore.dev>
References: <358154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358154/commits/b284c986f12984eac5f476538aa7407dea071e73
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove individual rust sub packages,
as they were not working in the next version (v1.0.6) when built seperately
Rust sub-packages are now built as scx.rustscheds

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/os-specific/linux/scx/default.nix        |   88 +-
 .../linux/scx/scx_bpfland/Cargo.lock          | 1530 ---------------
 .../linux/scx/scx_bpfland/default.nix         |   38 -
 pkgs/os-specific/linux/scx/scx_cscheds.nix    |   84 +-
 pkgs/os-specific/linux/scx/scx_full.nix       |   16 +-
 .../os-specific/linux/scx/scx_lavd/Cargo.lock | 1646 ----------------
 .../linux/scx/scx_lavd/default.nix            |   37 -
 .../linux/scx/scx_layered/Cargo.lock          | 1672 ----------------
 .../linux/scx/scx_layered/default.nix         |   36 -
 .../linux/scx/scx_rlfifo/Cargo.lock           | 1486 ---------------
 .../linux/scx/scx_rlfifo/default.nix          |   37 -
 .../linux/scx/scx_rustland/Cargo.lock         | 1630 ----------------
 .../linux/scx/scx_rustland/default.nix        |   38 -
 pkgs/os-specific/linux/scx/scx_rustscheds.nix |   80 +
 .../linux/scx/scx_rusty/Cargo.lock            | 1689 -----------------
 .../linux/scx/scx_rusty/default.nix           |   38 -
 pkgs/os-specific/linux/scx/update.sh          |   25 +-
 pkgs/os-specific/linux/scx/version.json       |    3 +-
 18 files changed, 182 insertions(+), 9991 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/scx/scx_bpfland/Cargo.lock
 delete mode 100644 pkgs/os-specific/linux/scx/scx_bpfland/default.nix
 delete mode 100644 pkgs/os-specific/linux/scx/scx_lavd/Cargo.lock
 delete mode 100644 pkgs/os-specific/linux/scx/scx_lavd/default.nix
 delete mode 100644 pkgs/os-specific/linux/scx/scx_layered/Cargo.lock
 delete mode 100644 pkgs/os-specific/linux/scx/scx_layered/default.nix
 delete mode 100644 pkgs/os-specific/linux/scx/scx_rlfifo/Cargo.lock
 delete mode 100644 pkgs/os-specific/linux/scx/scx_rlfifo/default.nix
 delete mode 100644 pkgs/os-specific/linux/scx/scx_rustland/Cargo.lock
 delete mode 100644 pkgs/os-specific/linux/scx/scx_rustland/default.nix
 create mode 100644 pkgs/os-specific/linux/scx/scx_rustscheds.nix
 delete mode 100644 pkgs/os-specific/linux/scx/scx_rusty/Cargo.lock
 delete mode 100644 pkgs/os-specific/linux/scx/scx_rusty/default.nix

[nixlore: this patch is 280419 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/os-specific/linux/scx/default.nix b/pkgs/os-specific/linux/scx/default.nix
diff --git a/pkgs/os-specific/linux/scx/scx_bpfland/Cargo.lock b/pkgs/os-specific/linux/scx/scx_bpfland/Cargo.lock
diff --git a/pkgs/os-specific/linux/scx/scx_bpfland/default.nix b/pkgs/os-specific/linux/scx/scx_bpfland/default.nix
diff --git a/pkgs/os-specific/linux/scx/scx_cscheds.nix b/pkgs/os-specific/linux/scx/scx_cscheds.nix
diff --git a/pkgs/os-specific/linux/scx/scx_full.nix b/pkgs/os-specific/linux/scx/scx_full.nix
diff --git a/pkgs/os-specific/linux/scx/scx_lavd/Cargo.lock b/pkgs/os-specific/linux/scx/scx_lavd/Cargo.lock
diff --git a/pkgs/os-specific/linux/scx/scx_lavd/default.nix b/pkgs/os-specific/linux/scx/scx_lavd/default.nix
diff --git a/pkgs/os-specific/linux/scx/scx_layered/Cargo.lock b/pkgs/os-specific/linux/scx/scx_layered/Cargo.lock
diff --git a/pkgs/os-specific/linux/scx/scx_layered/default.nix b/pkgs/os-specific/linux/scx/scx_layered/default.nix
diff --git a/pkgs/os-specific/linux/scx/scx_rlfifo/Cargo.lock b/pkgs/os-specific/linux/scx/scx_rlfifo/Cargo.lock
diff --git a/pkgs/os-specific/linux/scx/scx_rlfifo/default.nix b/pkgs/os-specific/linux/scx/scx_rlfifo/default.nix
diff --git a/pkgs/os-specific/linux/scx/scx_rustland/Cargo.lock b/pkgs/os-specific/linux/scx/scx_rustland/Cargo.lock
diff --git a/pkgs/os-specific/linux/scx/scx_rustland/default.nix b/pkgs/os-specific/linux/scx/scx_rustland/default.nix
diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
diff --git a/pkgs/os-specific/linux/scx/scx_rusty/Cargo.lock b/pkgs/os-specific/linux/scx/scx_rusty/Cargo.lock
diff --git a/pkgs/os-specific/linux/scx/scx_rusty/default.nix b/pkgs/os-specific/linux/scx/scx_rusty/default.nix
diff --git a/pkgs/os-specific/linux/scx/update.sh b/pkgs/os-specific/linux/scx/update.sh
diff --git a/pkgs/os-specific/linux/scx/version.json b/pkgs/os-specific/linux/scx/version.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/b284c986f12984eac5f476538aa7407dea071e73.patch
