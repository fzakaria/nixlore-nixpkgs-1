From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] liburing: fix musl build
Date: Sun, 11 Aug 2024 14:25:24 +0000
Message-ID: <333923.patch.fd4d7d49ade0@nixpkgs.nixlore.dev>
In-Reply-To: <333923@nixpkgs.nixlore.dev>
References: <333923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333923/commits/fd4d7d49ade085b8567a49b134796eea202f5b90
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/liburing/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/liburing/default.nix b/pkgs/development/libraries/liburing/default.nix
index c35df57b6052..8ae6e09c47d3 100644
--- a/pkgs/development/libraries/liburing/default.nix
+++ b/pkgs/development/libraries/liburing/default.nix
@@ -53,6 +53,12 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  preConfigure = lib.optionalString stdenv.hostPlatform.isMusl ''
+    # test uses error.h, which is not provided by musl
+    substituteInPlace test/Makefile --replace-fail init-mem.c ""
+    rm test/init-mem.c
+  '';
+
   meta = with lib; {
     description = "Userspace library for the Linux io_uring API";
     homepage = "https://github.com/axboe/liburing";
