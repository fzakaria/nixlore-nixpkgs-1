From: "Hadi" <hadilashkari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/mobile/androidenv/ndk-bundle/default.nix
Date: Sun, 31 Mar 2024 02:22:18 +0000
Message-ID: <300386.patch.521ab4f5449a@nixpkgs.nixlore.dev>
In-Reply-To: <300386@nixpkgs.nixlore.dev>
References: <300386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300386/commits/521ab4f5449a20059915fcef936096fc617bc407
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Philipp Mildenberger <philipp@mildenberger.me>
---
 pkgs/development/mobile/androidenv/ndk-bundle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
index 77a88e941cb0..0c4c41426f56 100644
--- a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
+++ b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
@@ -6,7 +6,7 @@ let
   runtime_paths = lib.makeBinPath (with pkgsHostHost; [
     coreutils file findutils gawk gnugrep gnused jdk python3 which
   ]) + ":${platform-tools}/platform-tools";
-  lib_paths = lib.makeLibraryPath (with pkgs; [ libcxx ]);
+  lib_paths = lib.makeLibraryPath (with pkgs; [ libcxx libxml2 ]);
 in
 deployAndroidPackage rec {
   inherit package os;
