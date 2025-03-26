From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] ceph: add upstream patch for GCC 14
Date: Wed, 26 Mar 2025 21:09:56 +0000
Message-ID: <393510.patch.7eb146d08c65@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/7eb146d08c65cb11206c4ecff29f16ee89d6478f
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #369777

(cherry picked from commit eef74a139b437531b81296927754cada5207c39e)
---
 pkgs/tools/filesystems/ceph/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index 2a88d1085106..f7429b42ac95 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -355,6 +355,12 @@ rec {
         stripLen = 1;
         extraPrefix = "src/s3select/";
       })
+
+      (fetchpatch2 {
+        name = "ceph-gcc-14.patch";
+        url = "https://github.com/ceph/ceph/commit/0eace4ea9ea42412d4d6a16d24a8660642e41173.patch?full_index=1";
+        hash = "sha256-v+AExf/npe4NgmVl2j6o8860nwF9YuzC/vR0TWxTrIE=";
+      })
     ];
 
     nativeBuildInputs = [
