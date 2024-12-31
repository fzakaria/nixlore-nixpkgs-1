From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] yarn2nix-moretea: avoid `lib.fileset`
Date: Tue, 31 Dec 2024 15:06:21 +0000
Message-ID: <369694.patch.ba42e09bf2dc@nixpkgs.nixlore.dev>
In-Reply-To: <369694@nixpkgs.nixlore.dev>
References: <369694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369694/commits/ba42e09bf2dca362e84500f1169b921164bbb8de
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

[nixlore: this patch is 369554 bytes, so its hunks are left out. The file headers below are complete.]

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

The whole patch: https://github.com/NixOS/nixpkgs/commit/ba42e09bf2dca362e84500f1169b921164bbb8de.patch
