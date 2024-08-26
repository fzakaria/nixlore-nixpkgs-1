From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome-notes: Fix updateScript
Date: Mon, 26 Aug 2024 11:49:08 +0000
Message-ID: <337452.patch.7f91529a1708@nixpkgs.nixlore.dev>
In-Reply-To: <337452@nixpkgs.nixlore.dev>
References: <337452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337452/commits/7f91529a1708f13c15d87c3beb023d006fc436f3
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: Cannot find attribute ‘bijiben’.

Fixes c809e050bb98793669896452b81c42752ab7fa32.
---
 pkgs/by-name/gn/gnome-notes/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnome-notes/package.nix b/pkgs/by-name/gn/gnome-notes/package.nix
index 278a84349abb..c246cb5b912e 100644
--- a/pkgs/by-name/gn/gnome-notes/package.nix
+++ b/pkgs/by-name/gn/gnome-notes/package.nix
@@ -82,7 +82,10 @@ stdenv.mkDerivation rec {
   mesonFlags = [ "-Dupdate_mimedb=false" ];
 
   passthru = {
-    updateScript = gnome.updateScript { packageName = "bijiben"; };
+    updateScript = gnome.updateScript {
+      packageName = "bijiben";
+      attrPath = "gnome-notes";
+    };
   };
 
   meta = with lib; {
