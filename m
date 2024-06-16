From: "eriedaberrie" <eriedaberrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: fix icon file locations
Date: Sun, 16 Jun 2024 21:36:11 +0000
Message-ID: <320366.patch.b784eb33af3b@nixpkgs.nixlore.dev>
In-Reply-To: <320366@nixpkgs.nixlore.dev>
References: <320366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320366/commits/b784eb33af3bd11e3bcbb8e03fd95bb10d72d4e4
X-GitHub-Login: eriedaberrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 6998f0ab8847..2c60537b0cb4 100644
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
