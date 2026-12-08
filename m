From: "Nyan" <graphical.target@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] numworks-udev-rules: document manual update process
Date: Tue, 08 Dec 2026 17:41:16 +0000
Message-ID: <599502.patch.a22ae4c55745@nixpkgs.nixlore.dev>
In-Reply-To: <599502@nixpkgs.nixlore.dev>
References: <599502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599502/commits/a22ae4c557459ec535b8aeae71c8806962fa42e4
X-GitHub-Login: NyanCatForEver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numworks-udev-rules/package.nix | 2 ++
 pkgs/by-name/nu/numworks-udev-rules/update.sh   | 3 ---
 2 files changed, 2 insertions(+), 3 deletions(-)
 delete mode 100755 pkgs/by-name/nu/numworks-udev-rules/update.sh

diff --git a/pkgs/by-name/nu/numworks-udev-rules/package.nix b/pkgs/by-name/nu/numworks-udev-rules/package.nix
index 1903883ca604..572f535000bf 100644
--- a/pkgs/by-name/nu/numworks-udev-rules/package.nix
+++ b/pkgs/by-name/nu/numworks-udev-rules/package.nix
@@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
   pname = "numworks-udev-rules";
   version = "unstable-2020-08-31";
 
+  # Updated rules can be found here (requires logging in):
+  # https://my.numworks.com/devices/upgrade
   udevRules = ./50-numworks-calculator.rules;
   dontUnpack = true;
 
diff --git a/pkgs/by-name/nu/numworks-udev-rules/update.sh b/pkgs/by-name/nu/numworks-udev-rules/update.sh
deleted file mode 100755
index 3949f6fd8f41..000000000000
--- a/pkgs/by-name/nu/numworks-udev-rules/update.sh
+++ /dev/null
@@ -1,3 +0,0 @@
-#!/bin/sh
-
-wget -O 50-numworks-calculator.rules "https://workshop.numworks.com/files/drivers/linux/50-numworks-calculator.rules"
