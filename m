From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/54] olm: fix build with CMake 4
Date: Sat, 29 Mar 2025 22:09:49 +0000
Message-ID: <394444.patch.ff731f2d16ad@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/ff731f2d16ad56e65a29181615a82471671c236d
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, not this package again.

Co-authored-by: K900 <me@0upti.me>
---
 pkgs/by-name/ol/olm/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ol/olm/package.nix b/pkgs/by-name/ol/olm/package.nix
index c52415b43dc5..e1eece806206 100644
--- a/pkgs/by-name/ol/olm/package.nix
+++ b/pkgs/by-name/ol/olm/package.nix
@@ -25,6 +25,11 @@ stdenv.mkDerivation rec {
     substituteInPlace olm.pc.in \
       --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
       --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'cmake_minimum_required(VERSION 3.4)' \
+        'cmake_minimum_required(VERSION 3.10)'
   ''
   # Clang 19 has become more strict about assigning to const variables
   # Patch from https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=281497
