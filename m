From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ceph: Add patch to fix Python `packaging` import (runtime semi-crash).
Date: Sat, 31 Aug 2024 13:55:13 +0000
Message-ID: <338630.patch.e71c31fd1b25@nixpkgs.nixlore.dev>
In-Reply-To: <338630@nixpkgs.nixlore.dev>
References: <338630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338630/commits/e71c31fd1b25486cb9641a074473d9f8e7c2e5b0
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/330226#issuecomment-2268421031

(cherry picked from commit 6db7ec170400f2ea1ff5c5df9ed7c3902e29192c)
---
 pkgs/tools/filesystems/ceph/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index ab96126b1013..4b1e140867f8 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -4,6 +4,7 @@
 , fetchurl
 , fetchFromGitHub
 , fetchPypi
+, fetchpatch
 
 # Build time
 , cmake
@@ -318,6 +319,17 @@ in rec {
     pname = "ceph";
     inherit src version;
 
+    patches = [
+      # Fixes mgr not being able to import `packaging` due to autotools >= 70.
+      # Remove once https://github.com/ceph/ceph/pull/58624 is merged, see
+      # https://github.com/NixOS/nixpkgs/pull/330226#issuecomment-2268421031
+      (fetchpatch {
+        url = "https://github.com/ceph/ceph/commit/8da2d857fa8fdfedd7aad0ca90e1780a3ed085c9.patch";
+        name = "ceph-mgr-python-fix-packaging-import.patch";
+        hash = "sha256-3Yl1X6UfTf0XCXJxgRnM/Js9sz8tS+hsqViY6gDExoI=";
+      })
+    ];
+
     postPatch = ''
       substituteInPlace cmake/modules/Finduring.cmake \
         --replace-fail "liburing.a liburing" "uring"
