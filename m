From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] erofs-utils: enable zstd
Date: Tue, 25 Feb 2025 10:07:04 +0000
Message-ID: <384970.patch.07d7d24745a9@nixpkgs.nixlore.dev>
In-Reply-To: <384970@nixpkgs.nixlore.dev>
References: <384970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384970/commits/07d7d24745a9279507fa5a1da522241e587114a6
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/erofs-utils/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/er/erofs-utils/package.nix b/pkgs/by-name/er/erofs-utils/package.nix
index 4f4e280b3e4f..32d0ba0f81fe 100644
--- a/pkgs/by-name/er/erofs-utils/package.nix
+++ b/pkgs/by-name/er/erofs-utils/package.nix
@@ -9,6 +9,7 @@
   lz4,
   xz,
   zlib,
+  zstd,
   libselinux,
   fuseSupport ? stdenv.hostPlatform.isLinux,
   selinuxSupport ? false,
@@ -37,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
       lz4
       zlib
       xz
+      zstd
     ]
     ++ lib.optionals fuseSupport [ fuse ]
     ++ lib.optionals selinuxSupport [ libselinux ];
