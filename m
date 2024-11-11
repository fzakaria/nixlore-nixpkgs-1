From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] rpm: fixup %_var macro
Date: Mon, 11 Nov 2024 15:34:26 +0000
Message-ID: <355224.patch.5f91d453d0ed@nixpkgs.nixlore.dev>
In-Reply-To: <355224@nixpkgs.nixlore.dev>
References: <355224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355224/commits/5f91d453d0ed6f14d2e6aa0efbb7375f212032ed
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #377078
---
 pkgs/tools/package-management/rpm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
index ff427b7e4fc9..522e21459f34 100644
--- a/pkgs/tools/package-management/rpm/default.nix
+++ b/pkgs/tools/package-management/rpm/default.nix
@@ -101,6 +101,8 @@ stdenv.mkDerivation rec {
       "-DWITH_DBUS=OFF"
       # libselinux is missing propagatedBuildInputs
       "-DWITH_SELINUX=OFF"
+
+      "-DCMAKE_INSTALL_LOCALSTATEDIR=/var"
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       "-DMKTREE_BACKEND=rootfs"
