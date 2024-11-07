From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] pkgsi686Linux.swtpm: pull upstream 64-bit file api fix
Date: Thu, 07 Nov 2024 10:46:18 +0000
Message-ID: <354201.patch.5b136316aaca@nixpkgs.nixlore.dev>
In-Reply-To: <354201@nixpkgs.nixlore.dev>
References: <354201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354201/commits/5b136316aacadd0447dc24ba04c449d287ca8cea
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build of `pkgsi686Linux.swtpm` fails on
filesystems with 64-bit inodes as:

   FAIL: test_parameters
   FAIL: test_swtpm_setup_file_backend
   FAIL: test_swtpm_setup_overwrite
   FAIL: test_tpm2_swtpm_setup_create_cert
   FAIL: test_tpm2_swtpm_setup_overwrite
   FAIL: test_swtpm_setup_create_cert
   FAIL: test_tpm2_parameters
---
 pkgs/tools/security/swtpm/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/security/swtpm/default.nix b/pkgs/tools/security/swtpm/default.nix
index 6b1bdb4c03ab..0332de516e8d 100644
--- a/pkgs/tools/security/swtpm/default.nix
+++ b/pkgs/tools/security/swtpm/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , autoreconfHook
 , pkg-config
 , libtasn1, openssl, fuse, glib, libseccomp, json-glib
@@ -25,6 +26,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-48/BOzGPoKr/BGEXFo3FXWr6ZoPB+ixZIvv78g6L294=";
   };
 
+  patches = [
+    # Enable 64-bit file API on 32-bit systems:
+    #   https://github.com/stefanberger/swtpm/pull/941
+    (fetchpatch {
+      name = "64-bit-file-api.patch";
+      url = "https://github.com/stefanberger/swtpm/commit/599e2436d4f603ef7c83fad11d76b5546efabefc.patch";
+      hash = "sha256-cS/BByOJeNNevQ1B3Ij1kykJwixVwGoikowx7j9gRmA=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config unixtools.netstat expect socat
     perl # for pod2man
