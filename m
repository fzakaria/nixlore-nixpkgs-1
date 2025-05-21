From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] wivrn: patch monado to work with vulkan-headers >= 1.4.310
Date: Wed, 21 May 2025 16:47:26 +0000
Message-ID: <409481.patch.4acf56d485d2@nixpkgs.nixlore.dev>
In-Reply-To: <409481@nixpkgs.nixlore.dev>
References: <409481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409481/commits/4acf56d485d2de7fd478bb9a2250aa60746fe850
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1aa6bf6f60d1f3f06fe8791ead84b4f9a8e427b6)
---
 pkgs/by-name/wi/wivrn/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index 178aed6fcbea..3c9288d25694 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   fetchFromGitHub,
   fetchFromGitLab,
+  fetchpatch2,
   applyPatches,
   autoAddDriverRunpath,
   avahi,
@@ -71,6 +72,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     patches = [
       ./force-enable-steamvr_lh.patch
+      (fetchpatch2 {
+        url = "https://gitlab.freedesktop.org/monado/monado/-/commit/2a6932d46dad9aa957205e8a47ec2baa33041076.patch";
+        hash = "sha256-CZMbGgx7mEDcjcoRJHDZ5P6BecFW8CB4fpzxQ9bpAvE=";
+      })
     ];
 
     postPatch = ''
