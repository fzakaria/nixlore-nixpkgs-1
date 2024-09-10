From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] calibre: don't overwrite gpl3Plus license when unrar support is enabled
Date: Tue, 10 Sep 2024 23:08:15 +0000
Message-ID: <341115.patch.1009145c3037@nixpkgs.nixlore.dev>
In-Reply-To: <341115@nixpkgs.nixlore.dev>
References: <341115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341115/commits/1009145c3037535fee06a9bd5a8b199d0502ce21
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calibre/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index 036e7449a5bb..e3f2c7efc894 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -219,9 +219,9 @@ stdenv.mkDerivation (finalAttrs: {
       free and open source and great for both casual users and computer experts.
     '';
     changelog = "https://github.com/kovidgoyal/calibre/releases/tag/v${finalAttrs.version}";
-    license = if unrarSupport
-              then lib.licenses.unrar
-              else lib.licenses.gpl3Plus;
+    license = [ lib.licenses.gpl3Plus ]
+      # the extra unfree is because gpl license cannot legally be combined with unfree licenses
+      ++ lib.optionals unrarSupport [ lib.licenses.unrar lib.licenses.unfree];
     maintainers = with lib.maintainers; [ pSub ];
     platforms = lib.platforms.unix;
     broken = stdenv.isDarwin;
