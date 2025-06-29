From: "Daniel Cox" <63171098+dan-kc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] align with freedesktop.org spec
Date: Sun, 29 Jun 2025 18:41:07 +0000
Message-ID: <421084.patch.2bf668936b19@nixpkgs.nixlore.dev>
In-Reply-To: <421084@nixpkgs.nixlore.dev>
References: <421084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421084/commits/2bf668936b19fdd1986d837c787b00eca790e210
X-GitHub-Login: dan-kc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunsama/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/sunsama/package.nix b/pkgs/by-name/su/sunsama/package.nix
index cb4696735d07..07b202838360 100644
--- a/pkgs/by-name/su/sunsama/package.nix
+++ b/pkgs/by-name/su/sunsama/package.nix
@@ -18,7 +18,7 @@ appimageTools.wrapType2 {
   inherit pname version src;
   extraInstallCommands = ''
     install -Dm444 ${appimageContents}/sunsama.desktop $out/share/applications/sunsama.desktop
-    install -Dm444 ${appimageContents}/usr/share/icons/hicolor/512x512/apps/sunsama.png $out/share/pixmaps/sunsama.png
+    install -Dm444 {${appimageContents}/usr,$out}/share/icons/hicolor/512x512/apps/sunsama.png
     substituteInPlace $out/share/applications/sunsama.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=sunsama'
   '';
