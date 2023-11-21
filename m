From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/34] libguestfs: Fix build with libxml2 2.12
Date: Tue, 21 Nov 2023 21:30:34 +0000
Message-ID: <269060.patch.cebbae7bb787@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/cebbae7bb78763cc912e8afd76d4a70d90b6c552
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libguestfs/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/libguestfs/default.nix b/pkgs/development/libraries/libguestfs/default.nix
index 0b2b4278a65a..7f15eaa379bf 100644
--- a/pkgs/development/libraries/libguestfs/default.nix
+++ b/pkgs/development/libraries/libguestfs/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchurl
+, fetchpatch
 , pkg-config
 , autoreconfHook
 , makeWrapper
@@ -114,6 +115,12 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals (!javaSupport) [ "--without-java" ];
   patches = [
     ./libguestfs-syms.patch
+
+    # Fix build with libxml2 2.12
+    (fetchpatch {
+      url = "https://github.com/libguestfs/libguestfs/commit/02c39dc5e8109ddb911d90759883a504008ba509.patch";
+      hash = "sha256-glYWztbDFokZf05OvOPfARCT16LsjgiL5b37VK87UXA=";
+    })
   ];
 
   createFindlibDestdir = true;
