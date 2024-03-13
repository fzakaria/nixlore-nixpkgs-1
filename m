From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] openrazer-daemon: migrate to by-name
Date: Wed, 13 Mar 2024 02:04:17 +0000
Message-ID: <295499.patch.00a389fad106@nixpkgs.nixlore.dev>
In-Reply-To: <295499@nixpkgs.nixlore.dev>
References: <295499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295499/commits/00a389fad106364f52da2ef8c34b8d041cfe826f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrazer-daemon/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix              | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/op/openrazer-daemon/package.nix

diff --git a/pkgs/by-name/op/openrazer-daemon/package.nix b/pkgs/by-name/op/openrazer-daemon/package.nix
new file mode 100644
index 000000000000..2b8b65d9d5ed
--- /dev/null
+++ b/pkgs/by-name/op/openrazer-daemon/package.nix
@@ -0,0 +1,4 @@
+{ python3Packages }:
+
+with python3Packages;
+toPythonApplication openrazer-daemon
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8b7028e1d34..4d77b4c36eff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33793,8 +33793,6 @@ with pkgs;
 
   libopenmpt-modplug = callPackage ../development/libraries/audio/libopenmpt-modplug { };
 
-  openrazer-daemon = python3Packages.toPythonApplication python3Packages.openrazer-daemon;
-
   opusfile = callPackage ../applications/audio/opusfile { };
 
   opustags = callPackage ../applications/audio/opustags { };
