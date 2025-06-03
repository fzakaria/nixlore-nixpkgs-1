From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vgmtrans-beta: Add unstable git updater
Date: Tue, 03 Jun 2025 20:52:53 +0000
Message-ID: <413719.patch.c6ac0e450d62@nixpkgs.nixlore.dev>
In-Reply-To: <413719@nixpkgs.nixlore.dev>
References: <413719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413719/commits/c6ac0e450d629b82fe785a89980a72a1a9438eaa
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmtrans-beta/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/vg/vgmtrans-beta/package.nix b/pkgs/by-name/vg/vgmtrans-beta/package.nix
index d871a91d91cc..b592ca23c6c3 100644
--- a/pkgs/by-name/vg/vgmtrans-beta/package.nix
+++ b/pkgs/by-name/vg/vgmtrans-beta/package.nix
@@ -11,6 +11,7 @@
   minizip-ng,
   libbass,
   libbassmidi,
+  unstableGitUpdater,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vgmtrans-beta";
@@ -43,6 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${minizip-ng.src} lib/minizip-ng
   '';
 
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+  };
+
   meta = {
     description = "Tool to convert proprietary, sequenced videogame music to industry-standard formats";
     homepage = "https://github.com/vgmtrans/vgmtrans";
