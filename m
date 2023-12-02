From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/40] prelink: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:52:10 +0000
Message-ID: <271568.patch.8c0863670b93@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/8c0863670b93506babff846bfd879d432dafe719
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See nixos/nixpkgs#271473
---
 pkgs/development/tools/misc/prelink/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/misc/prelink/default.nix b/pkgs/development/tools/misc/prelink/default.nix
index d5c742841190..a2da87136001 100644
--- a/pkgs/development/tools/misc/prelink/default.nix
+++ b/pkgs/development/tools/misc/prelink/default.nix
@@ -1,8 +1,8 @@
 { stdenv
 , lib
-, fetchgit
 , autoreconfHook
-, libelf
+, elfutils
+, fetchgit
 , libiberty
 }:
 
@@ -26,9 +26,9 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    stdenv.cc.libc
-    libelf
+    elfutils
     libiberty
+    stdenv.cc.libc
   ];
 
   # most tests fail
