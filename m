From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/42] supercell-wx: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:20:00 +0000
Message-ID: <579597.patch.a96b4f822c4a@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/a96b4f822c4aa16b7bf90d28a9a8a380df275cda
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/su/supercell-wx/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
index 744e0a41a84e..2dab3c4b67fa 100644
--- a/pkgs/by-name/su/supercell-wx/package.nix
+++ b/pkgs/by-name/su/supercell-wx/package.nix
@@ -169,9 +169,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  # Install .desktop file and icons
+  # Install .desktop file, AppStream metainfo and icons
   postInstall = ''
     install -m0644 -D "$src/scwx-qt/res/linux/supercell-wx.desktop" "$out/share/applications/supercell-wx.desktop"
+    install -m0644 -D "scwx-qt/res/linux/net.supercellwx.app.metainfo.xml" "$out/share/metainfo/net.supercellwx.app.metainfo.xml"
     install -m0644 -D "$src/scwx-qt/res/icons/scwx-256.png"  "$out/share/icons/hicolor/256x256/apps/supercell-wx.png"
     install -m0644 -D "$src/scwx-qt/res/icons/scwx-64.png"  "$out/share/icons/hicolor/64x64/apps/supercell-wx.png"
   '';
