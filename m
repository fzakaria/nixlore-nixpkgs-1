From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/41] lockbook-desktop: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:33 +0000
Message-ID: <574150.patch.d4bded5bc995@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/d4bded5bc995c9ea13adc6b6bb315f613ec29400
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/lo/lockbook-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lo/lockbook-desktop/package.nix b/pkgs/by-name/lo/lockbook-desktop/package.nix
index 30fbb7ca1895..9469c59db63e 100644
--- a/pkgs/by-name/lo/lockbook-desktop/package.nix
+++ b/pkgs/by-name/lo/lockbook-desktop/package.nix
@@ -71,6 +71,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     install -D docs/graphics/logo.svg $out/share/icons/hicolor/scalable/apps/lockbook.svg
+    install -Dm644 utils/dev/flatpak-package/net.lockbook.Lockbook.metainfo.xml -t $out/share/metainfo
   '';
 
   meta = {
