From: "Martin Wimpress" <martin@wimpress.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] wavebox: complete the removal of $appname variable
Date: Fri, 05 Jul 2024 13:42:27 +0000
Message-ID: <324822.patch.f5318fbd3b98@nixpkgs.nixlore.dev>
In-Reply-To: <324822@nixpkgs.nixlore.dev>
References: <324822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324822/commits/f5318fbd3b98fc532cf1168a9f4b44b1b9afb858
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/wavebox/default.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
index ff7a9dd914b6..d143664601b2 100644
--- a/pkgs/applications/networking/instant-messengers/wavebox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
@@ -89,13 +89,13 @@ in stdenv.mkDerivation (finalAttrs: {
     cp -a usr/share/* $out/share
 
 
-    substituteInPlace $out/share/wavebox.io/$appname/$appname-launcher \
+    substituteInPlace $out/share/wavebox.io/wavebox/wavebox-launcher \
       --replace-fail 'CHROME_WRAPPER' 'WRAPPER'
-    substituteInPlace $out/share/applications/$appname.desktop \
+    substituteInPlace $out/share/applications/wavebox.desktop \
       --replace-fail /opt/wavebox.io/wavebox/wavebox-launcher $exe
-    substituteInPlace $out/share/menu/$appname.menu \
+    substituteInPlace $out/share/menu/wavebox.menu \
       --replace-fail /opt $out/share \
-      --replace-fail $out/share/wavebox.io/$appname/$appname $exe
+      --replace-fail $out/share/wavebox.io/wavebox/wavebox $exe
 
     for icon_file in $out/share/wavebox.io/wavebox/product_logo_[0-9]*.png; do
       num_and_suffix="''${icon_file##*logo_}"
