From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] libarchive: Remove dependency on e2fsprogs
Date: Fri, 04 Jul 2025 14:10:13 +0000
Message-ID: <422427.patch.16f1e5230a37@nixpkgs.nixlore.dev>
In-Reply-To: <422427@nixpkgs.nixlore.dev>
References: <422427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422427/commits/16f1e5230a37939a71e5e2c113c88ef5e7ab43aa
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See [libarchive PR for details](https://github.com/libarchive/libarchive/pull/2689)

This produces bit-for-bit identical results. Tested by adding `__contentAddressed = true;`

This removes the dependency that `cmake` has on `e2fsprogs`, and
therefore the dependency it has on `systemd`, which drastically
reduces the rebuild count of both of those.
---
 pkgs/by-name/li/libarchive/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index eab7ca4e0d1d..8a2a308a6958 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -6,7 +6,7 @@
   attr,
   autoreconfHook,
   bzip2,
-  e2fsprogs,
+  fetchpatch,
   glibcLocalesUtf8,
   lzo,
   openssl,
@@ -41,6 +41,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-KN5SvQ+/g/OOa+hntMX3D8p5IEWO0smke5WK+DwrOH0=";
   };
 
+  patches = [
+    # https://github.com/libarchive/libarchive/pull/2689
+    # Remove after next release.
+    (fetchpatch {
+      url = "https://github.com/libarchive/libarchive/commit/489d0b8e2f1fafd3b7ebf98f389ca67462c34651.patch?full_index=1";
+      hash = "sha256-r+tSJ+WA0VKCjg+8MfS5/RqcB+aAMZ2dK0YUh+U1q78=";
+    })
+  ];
+
   outputs = [
     "out"
     "lib"
@@ -96,7 +105,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       acl
       attr
-      e2fsprogs
     ]
     ++ lib.optional xarSupport libxml2;
 
