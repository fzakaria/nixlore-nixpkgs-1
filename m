From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outils: fix build
Date: Thu, 02 Jan 2025 13:44:18 +0000
Message-ID: <370239.patch.b895f9201940@nixpkgs.nixlore.dev>
In-Reply-To: <370239@nixpkgs.nixlore.dev>
References: <370239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370239/commits/b895f9201940f6b1ddd1dd23eb59d4e7521a9c4c
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/outils/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ou/outils/package.nix b/pkgs/by-name/ou/outils/package.nix
index a133d68e30c8..416bfc9abac9 100644
--- a/pkgs/by-name/ou/outils/package.nix
+++ b/pkgs/by-name/ou/outils/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   lib,
 }:
 
@@ -15,6 +16,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-FokJytwQsbGsryBzyglpb1Hg3wti/CPQTOfIGIz9ThA=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/leahneukirchen/outils/commit/50877e1bf7c905044e0b50b227ecff48cfec394b.patch?full_index=1";
+      name = "outils-add-recallocarray-prototype.patch";
+      hash = "sha256-jOnCMPcHKMRR3J0Yh+ZTHAn7P85FO80yXVX0K2vtlVk=";
+    })
+  ];
+
   makeFlags = [ "PREFIX=$(out)" ];
 
   meta = with lib; {
