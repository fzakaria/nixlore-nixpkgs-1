From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aewan: apply patches to fix build failures
Date: Sat, 22 Mar 2025 09:04:18 +0000
Message-ID: <392035.patch.fd313f019fb0@nixpkgs.nixlore.dev>
In-Reply-To: <392035@nixpkgs.nixlore.dev>
References: <392035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392035/commits/fd313f019fb0ab56dbab0bde29f7efe7877b2983
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://sourceforge.net/p/aewan/bugs/14/
- https://sourceforge.net/p/aewan/bugs/16/
---
 pkgs/by-name/ae/aewan/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ae/aewan/package.nix b/pkgs/by-name/ae/aewan/package.nix
index 6a93cc9de774..9ebb2a4d1479 100644
--- a/pkgs/by-name/ae/aewan/package.nix
+++ b/pkgs/by-name/ae/aewan/package.nix
@@ -28,6 +28,18 @@ stdenv.mkDerivation rec {
       # patch is in CVS diff format, add 'a/' prefix
       extraPrefix = "";
     })
+    # https://sourceforge.net/p/aewan/bugs/14/
+    (fetchpatch {
+      url = "https://sourceforge.net/p/aewan/bugs/14/attachment/aewan-1.0.01-fix-incompatible-function-pointer-types.patch";
+      sha256 = "sha256-NlnsOe/OCMXCrehBq20e0KOMcWt5rUv9fIvu9eoOMqw=";
+    })
+    # https://sourceforge.net/p/aewan/bugs/16/
+    (fetchpatch {
+      url = "https://sourceforge.net/p/aewan/bugs/16/attachment/implicit-function-declaration.patch";
+      sha256 = "sha256-RWFJRDaYoiQySkB2L09JHSX90zgIJ9q16IrPhg03Ruc=";
+      # patch is in CVS diff format, add 'a/' prefix
+      extraPrefix = "";
+    })
   ];
 
   buildInputs = [
