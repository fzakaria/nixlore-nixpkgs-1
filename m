From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfsprogs: 6.13.0 -> 6.15.0
Date: Fri, 27 Jun 2025 16:56:57 +0000
Message-ID: <420578.patch.22102d334bbf@nixpkgs.nixlore.dev>
In-Reply-To: <420578@nixpkgs.nixlore.dev>
References: <420578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420578/commits/22102d334bbfbae887b2facd61df9f9cfc0efc22
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.kernel.org/pub/scm/fs/xfs/xfsprogs-dev.git/tree/doc/CHANGES?id=d0884c436c82dddbf5f5ef57acfbf784ff7f7832#n1
https://git.kernel.org/pub/scm/fs/xfs/xfsprogs-dev.git/tree/doc/CHANGES?id=d0884c436c82dddbf5f5ef57acfbf784ff7f7832#n33
---
 pkgs/by-name/xf/xfsprogs/package.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/xf/xfsprogs/package.nix b/pkgs/by-name/xf/xfsprogs/package.nix
index 8c6d0fb636fb..08d1aae32cdd 100644
--- a/pkgs/by-name/xf/xfsprogs/package.nix
+++ b/pkgs/by-name/xf/xfsprogs/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPackages,
   fetchurl,
-  fetchpatch,
   autoreconfHook,
   gettext,
   pkg-config,
@@ -17,27 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "xfsprogs";
-  version = "6.13.0";
+  version = "6.15.0";
 
   src = fetchurl {
     url = "mirror://kernel/linux/utils/fs/xfs/xfsprogs/${pname}-${version}.tar.xz";
-    hash = "sha256-BFmTP5PZTIK8J4nnvWN0InPZ10IHza5n3DAyA42ggzc=";
+    hash = "sha256-E7kfdL7vitERN/fZ1xBVVz2R6WG8VbsCRZVvabhM1wQ=";
   };
 
-  patches = [
-    (fetchurl {
-      name = "icu76.patch";
-      url = "https://lore.kernel.org/linux-xfs/20250212081649.3502717-1-hi@alyssa.is/raw";
-      hash = "sha256-Z7BW0B+/5eHWXdHre++wRtdbU/P6XZqudYx6EK5msIU=";
-    })
-    # Backport which fixes pkgsCross.armv7l-hf-multiplatform.xfsprogs
-    (fetchpatch {
-      name = "32-bit.patch";
-      url = "https://web.git.kernel.org/pub/scm/fs/xfs/xfsprogs-dev.git/patch/mkfs/proto.c?id=a5466cee9874412cfdd187f07c5276e1d4ef0fea";
-      hash = "sha256-svC7pSbblWfO5Khots2kWWfDMBXUrU35fk5wsdYuPQI=";
-    })
-  ];
-
   outputs = [
     "bin"
     "dev"
