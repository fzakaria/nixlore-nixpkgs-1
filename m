From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] handheld-daemon-ui: copy icon to correct folder
Date: Thu, 18 Apr 2024 10:40:37 +0000
Message-ID: <305027.patch.9ff4790805b0@nixpkgs.nixlore.dev>
In-Reply-To: <305027@nixpkgs.nixlore.dev>
References: <305027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305027/commits/9ff4790805b08d7b0ff1d501606eb4ee2c28f675
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon-ui/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/handheld-daemon-ui/package.nix b/pkgs/by-name/ha/handheld-daemon-ui/package.nix
index 1aa8266ece44..a1131ea5c23d 100644
--- a/pkgs/by-name/ha/handheld-daemon-ui/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon-ui/package.nix
@@ -25,7 +25,9 @@ appimageTools.wrapType2 {
       $out/share/applications/hhd-ui.desktop \
       --replace-fail "Exec=AppRun" "Exec=hhd-ui" \
       --replace-fail "Categories=game;" "Categories=Game;"
-    cp ${extractedFiles}/usr/share/icons $out/share -r
+    iconDir=$out/share/icons/hicolor/512x512/apps
+    mkdir -p $iconDir
+    cp ${extractedFiles}/hhd-ui.png $iconDir
   '';
 
   meta = with lib; {
