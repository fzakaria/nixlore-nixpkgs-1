From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests.cross.sanity: restrict pkgsMusl.pkgsCross.gnu64.hello to x86_64-linux
Date: Mon, 23 Oct 2023 08:09:05 +0000
Message-ID: <262876.patch.ec15933f4ccc@nixpkgs.nixlore.dev>
In-Reply-To: <262876@nixpkgs.nixlore.dev>
References: <262876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262876/commits/ec15933f4ccc18be7ab7d5c2e6b99b49b556a3da
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cross/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index faace8fe91d0..cf33882cf2ed 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -145,8 +145,10 @@ let
     pkgs.pkgsCross.mips64el-linux-gnuabin32.stdenv
     pkgs.pkgsCross.mingwW64.stdenv
 
-    # musl-to-glibc cross on the same architecture tends to turn up
-    # lots of interesting corner cases
+  ] ++ lib.optionals (with pkgs.stdenv.buildPlatform; isx86_64 && isLinux) [
+    # Musl-to-glibc cross on the same architecture tends to turn up
+    # lots of interesting corner cases.  Only expected to work for
+    # x86_64-linux buildPlatform.
     pkgs.pkgsMusl.pkgsCross.gnu64.hello
   ];
 
