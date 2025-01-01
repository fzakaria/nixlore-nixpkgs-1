From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] yarn2nix-moretea: avoid `lib.fileset`
Date: Wed, 01 Jan 2025 15:17:24 +0000
Message-ID: <369977.patch.c2243741c61f@nixpkgs.nixlore.dev>
In-Reply-To: <369977@nixpkgs.nixlore.dev>
References: <369977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369977/commits/c2243741c61f83aac4f949bedadf953a7a6ff8cd
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ba42e09bf2dca362e84500f1169b921164bbb8de)
---
 .../tools/yarn2nix-moretea/default.nix        |  449 ++
 .../yarn2nix-moretea/internal/fixup_bin.js    |   53 +
 .../internal/fixup_yarn_lock.js               |   49 +
 .../yarn2nix-moretea/nix/expectShFunctions.sh |   30 +
 .../tools/yarn2nix-moretea/yarn.nix           | 4004 +++++++++++++++++
 .../yarn2nix-moretea/yarn2nix/default.nix     |  457 --
 .../yarn2nix/internal/fixup_bin.js            |   53 -
 .../yarn2nix/internal/fixup_yarn_lock.js      |   49 -
 .../yarn2nix/nix/expectShFunctions.sh         |   30 -
 .../tools/yarn2nix-moretea/yarn2nix/yarn.nix  | 4004 -----------------
 pkgs/top-level/all-packages.nix               |    2 +-
 11 files changed, 4586 insertions(+), 4594 deletions(-)
 create mode 100644 pkgs/development/tools/yarn2nix-moretea/default.nix
 create mode 100755 pkgs/development/tools/yarn2nix-moretea/internal/fixup_bin.js
 create mode 100755 pkgs/development/tools/yarn2nix-moretea/internal/fixup_yarn_lock.js
 create mode 100644 pkgs/development/tools/yarn2nix-moretea/nix/expectShFunctions.sh
 create mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn.nix
 delete mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
 delete mode 100755 pkgs/development/tools/yarn2nix-moretea/yarn2nix/internal/fixup_bin.js
 delete mode 100755 pkgs/development/tools/yarn2nix-moretea/yarn2nix/internal/fixup_yarn_lock.js
 delete mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/nix/expectShFunctions.sh
 delete mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.nix

[nixlore: this patch is 369623 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/yarn2nix-moretea/default.nix b/pkgs/development/tools/yarn2nix-moretea/default.nix
diff --git a/pkgs/development/tools/yarn2nix-moretea/internal/fixup_bin.js b/pkgs/development/tools/yarn2nix-moretea/internal/fixup_bin.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/internal/fixup_yarn_lock.js b/pkgs/development/tools/yarn2nix-moretea/internal/fixup_yarn_lock.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/nix/expectShFunctions.sh b/pkgs/development/tools/yarn2nix-moretea/nix/expectShFunctions.sh
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn.nix b/pkgs/development/tools/yarn2nix-moretea/yarn.nix
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/internal/fixup_bin.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/internal/fixup_bin.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/internal/fixup_yarn_lock.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/internal/fixup_yarn_lock.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/nix/expectShFunctions.sh b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/nix/expectShFunctions.sh
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c2243741c61f83aac4f949bedadf953a7a6ff8cd.patch
