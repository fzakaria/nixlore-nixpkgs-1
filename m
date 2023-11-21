From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/34] guestfs-tools: Fix build with libxml2 2.12
Date: Tue, 21 Nov 2023 21:30:37 +0000
Message-ID: <269060.patch.c7aa142be465@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/c7aa142be465897d4a4850179b9c3371d6f73ab3
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/guestfs-tools/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/virtualization/guestfs-tools/default.nix b/pkgs/tools/virtualization/guestfs-tools/default.nix
index 2b7cfb79d870..712d3ff1c958 100644
--- a/pkgs/tools/virtualization/guestfs-tools/default.nix
+++ b/pkgs/tools/virtualization/guestfs-tools/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchurl
+, fetchpatch
 , bash-completion
 , bison
 , cdrkit
@@ -36,6 +37,16 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-rH/MK9Xid+lb1bKnspCE3gATefBnHDZAQ3NRavhTvLA=";
   };
 
+  patches = [
+    # Fix build with libxml2 2.12
+    (fetchpatch {
+      url = "https://github.com/libguestfs/libguestfs-common/commit/6185aa8431b00ea3669e9e81e75233f4e865f828.patch";
+      hash = "sha256-bS0gXNSt2iCZudpiuGAotHQ7fo5E8CERlGCWo0GCFFA=";
+      stripLen = 1;
+      extraPrefix = "common/";
+    })
+  ];
+
   nativeBuildInputs = [
     bison
     cdrkit
