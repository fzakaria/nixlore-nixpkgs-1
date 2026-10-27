From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/42] orca-slicer: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:52 +0000
Message-ID: <579597.patch.c0d968ba163a@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/c0d968ba163ac2f72026f1835e3b1f4ffd24c88d
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091952.2egWO2eTJgvCr6BgfTgKvx1_KKYbx48uT5_qKepUM6o@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/or/orca-slicer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index e62f930b0f05..a24c006541b2 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -267,6 +267,7 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     rm $out/LICENSE.txt
+    install -Dm644 ../scripts/flatpak/com.orcaslicer.OrcaSlicer.metainfo.xml -t $out/share/metainfo
 
     # Headers and CMake files installed by the vendored stb_dxt library
     rm -r $out/include $out/lib
