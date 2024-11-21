From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] psst: move to by-name
Date: Thu, 21 Nov 2024 08:48:37 +0000
Message-ID: <357828.patch.cd04f10e7e21@nixpkgs.nixlore.dev>
In-Reply-To: <357828@nixpkgs.nixlore.dev>
References: <357828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357828/commits/cd04f10e7e21a0dd354cd12b1f85e68bf4bb1b05
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/psst/Cargo.lock       | 5656 -----------------
 pkgs/applications/audio/psst/default.nix      |   73 -
 .../audio/psst/make-build-reproducible.patch  |   66 -
 pkgs/applications/audio/psst/update.sh        |   43 -
 pkgs/by-name/ps/psst/Cargo.lock               | 5656 +++++++++++++++++
 .../ps/psst/make-build-reproducible.patch     |   66 +
 pkgs/by-name/ps/psst/package.nix              |   73 +
 pkgs/by-name/ps/psst/update.sh                |   43 +
 pkgs/top-level/all-packages.nix               |    2 -
 9 files changed, 5838 insertions(+), 5840 deletions(-)
 delete mode 100644 pkgs/applications/audio/psst/Cargo.lock
 delete mode 100644 pkgs/applications/audio/psst/default.nix
 delete mode 100644 pkgs/applications/audio/psst/make-build-reproducible.patch
 delete mode 100755 pkgs/applications/audio/psst/update.sh
 create mode 100644 pkgs/by-name/ps/psst/Cargo.lock
 create mode 100644 pkgs/by-name/ps/psst/make-build-reproducible.patch
 create mode 100644 pkgs/by-name/ps/psst/package.nix
 create mode 100755 pkgs/by-name/ps/psst/update.sh

[nixlore: this patch is 304736 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/audio/psst/Cargo.lock b/pkgs/applications/audio/psst/Cargo.lock
diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
diff --git a/pkgs/applications/audio/psst/make-build-reproducible.patch b/pkgs/applications/audio/psst/make-build-reproducible.patch
diff --git a/pkgs/applications/audio/psst/update.sh b/pkgs/applications/audio/psst/update.sh
diff --git a/pkgs/by-name/ps/psst/Cargo.lock b/pkgs/by-name/ps/psst/Cargo.lock
diff --git a/pkgs/by-name/ps/psst/make-build-reproducible.patch b/pkgs/by-name/ps/psst/make-build-reproducible.patch
diff --git a/pkgs/by-name/ps/psst/package.nix b/pkgs/by-name/ps/psst/package.nix
diff --git a/pkgs/by-name/ps/psst/update.sh b/pkgs/by-name/ps/psst/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/cd04f10e7e21a0dd354cd12b1f85e68bf4bb1b05.patch
