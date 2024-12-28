From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmraid: fix build with gcc 14
Date: Sat, 28 Dec 2024 07:30:53 +0000
Message-ID: <368747.patch.6f644ef4c0f6@nixpkgs.nixlore.dev>
In-Reply-To: <368747@nixpkgs.nixlore.dev>
References: <368747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368747/commits/6f644ef4c0f68de6eb9b4cd4b04ca103b0065f00
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dmraid/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/dmraid/default.nix b/pkgs/os-specific/linux/dmraid/default.nix
index ab366ad88ad5..9450c8ba0c47 100644
--- a/pkgs/os-specific/linux/dmraid/default.nix
+++ b/pkgs/os-specific/linux/dmraid/default.nix
@@ -44,6 +44,12 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ lvm2 ];
 
+  # Fix build with gcc 14
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=implicit-int"
+    "-Wno-error=return-mismatch"
+  ];
+
   # Hand-written Makefile does not have full dependencies to survive
   # parallel build:
   #   tools/dmraid.c:12:10: fatal error: dmraid/dmraid.h: No such file
