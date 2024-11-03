From: "eriedaberrie" <eriedaberrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] vesktop: fix icon file locations
Date: Sun, 03 Nov 2024 15:03:38 +0000
Message-ID: <353409.patch.30d06e26f780@nixpkgs.nixlore.dev>
In-Reply-To: <353409@nixpkgs.nixlore.dev>
References: <353409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353409/commits/30d06e26f780e3c26b5adc7569352cf9f42dadd1
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index a1adb7e9466f..518e39381ebc 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -117,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
       cp -r dist/*unpacked/resources $out/opt/Vesktop/
 
       for file in build/icon_*x32.png; do
-        file_suffix=''${file//icon_}
+        file_suffix=''${file//build\/icon_}
         install -Dm0644 $file $out/share/icons/hicolor/''${file_suffix//x32.png}/apps/vesktop.png
       done
     ''
