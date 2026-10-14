From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/41] oku: install desktop entry and AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:39 +0000
Message-ID: <574150.patch.f08f2d46d57d@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/f08f2d46d57dca07a22d07d2c1249d87fa155ab0
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/ok/oku/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ok/oku/package.nix b/pkgs/by-name/ok/oku/package.nix
index 486d1232325b..745dc1b6fdaa 100644
--- a/pkgs/by-name/ok/oku/package.nix
+++ b/pkgs/by-name/ok/oku/package.nix
@@ -55,10 +55,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.RUSTONIG_SYSTEM_LIBONIG = 1;
 
   # the program expects icons to be installed but the
-  # program does not install them itself
+  # program does not install them itself, nor its
+  # desktop entry and AppStream metainfo
   postInstall = ''
     mkdir -p $out/share/icons
     cp -r ${finalAttrs.src}/data/hicolor $out/share/icons
+    install -Dm644 data/io.github.OkuBrowser.oku.desktop -t $out/share/applications
+    install -Dm644 data/io.github.OkuBrowser.oku.metainfo.xml -t $out/share/metainfo
   '';
 
   passthru = {
