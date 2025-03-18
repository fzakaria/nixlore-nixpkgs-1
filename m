From: "Tillmann Gaida" <tillmann.gaida@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sanoid: fix sudo for syncoid
Date: Tue, 18 Mar 2025 18:40:36 +0000
Message-ID: <391043.patch.eeaf071c8daf@nixpkgs.nixlore.dev>
In-Reply-To: <391043@nixpkgs.nixlore.dev>
References: <391043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391043/commits/eeaf071c8daf5fddbf41b377af824933a8506b6d
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sanoid/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sa/sanoid/package.nix b/pkgs/by-name/sa/sanoid/package.nix
index 6a01474c0f65..433ae75ac0d6 100644
--- a/pkgs/by-name/sa/sanoid/package.nix
+++ b/pkgs/by-name/sa/sanoid/package.nix
@@ -71,6 +71,8 @@ stdenv.mkDerivation rec {
           lzop
           gzip
           pigz
+          # /run/booted-system/sw/bin contains a sudo that does not work, so we need to override the override to use /run/wrappers/bin/sudo
+          "/run/wrappers"
           "/run/booted-system/sw"
           zfs
         ]
