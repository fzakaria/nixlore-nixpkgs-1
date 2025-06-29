From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] glibc: Fix build with gcc-15
Date: Sun, 29 Jun 2025 20:58:15 +0000
Message-ID: <421115.patch.2a9a83e489e8@nixpkgs.nixlore.dev>
In-Reply-To: <421115@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115/commits/2a9a83e489e867280f65ae00fc61dc14be1de883
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index e4b9d66f7dd0..f6c9aa6755c4 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -162,6 +162,15 @@ stdenv.mkDerivation (
         -#define LIBIDN2_SONAME "libidn2.so.0"
         +#define LIBIDN2_SONAME "${lib.getLib libidn2}/lib/libidn2.so.0"
         EOF
+      ''
+      # For some reason, with gcc-15 build fails with the following error:
+      #
+      #     zic.c:3767:1: note: did you mean to specify it after ')' following function parameters?
+      #     zic.c:3781:1: error: standard 'reproducible' attribute can only be applied to function declarators or type specifiers with function type []
+      + ''
+        for path in timezone/zic.c timezone/zdump.c ; do
+          substituteInPlace $path  --replace-fail "ATTRIBUTE_REPRODUCIBLE" ""
+        done
       '';
 
     configureFlags =
