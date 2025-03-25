From: "s0me1newithhand7s" <litvinovb0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenpower: added patch for amd_pci_dev_to_node_id
Date: Tue, 25 Mar 2025 16:34:13 +0000
Message-ID: <393127.patch.47cf9aab82bf@nixpkgs.nixlore.dev>
In-Reply-To: <393127@nixpkgs.nixlore.dev>
References: <393127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393127/commits/47cf9aab82bf0eefa287343a91e3d820f284dcdd
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zenpower/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/os-specific/linux/zenpower/default.nix b/pkgs/os-specific/linux/zenpower/default.nix
index 019734b0a8eb..c19ae3beff63 100644
--- a/pkgs/os-specific/linux/zenpower/default.nix
+++ b/pkgs/os-specific/linux/zenpower/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   kernel,
+  fetchpatch,
   fetchFromGitea,
 }:
 
@@ -17,6 +18,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-d2WH8Zv7F0phZmEKcDiaak9On+Mo9bAFhMulT/N5FWI=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/AliEmreSenel/zenpower3/commit/cbb35320c4d1605a54c64e0dcd0293b13bc4dbcc.patch";
+      hash = "sha256-mEdfVE+qtCSKajordHDWwRo4QeR0mHB7sDE1zw805l8=";
+    })
+  ];
+
   hardeningDisable = [ "pic" ];
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
