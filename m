From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kotatogram-desktop-with-webkit: use mainProgram
Date: Sat, 02 Nov 2024 20:52:42 +0000
Message-ID: <353214.patch.4340feec952b@nixpkgs.nixlore.dev>
In-Reply-To: <353214@nixpkgs.nixlore.dev>
References: <353214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353214/commits/4340feec952b459b15053547ef5650bad521be47
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/kotatogram-desktop/with-webkit.nix                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/with-webkit.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/with-webkit.nix
index 684893491eda..0976f18bf9c7 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/with-webkit.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/with-webkit.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
   '';
   postFixup = ''
     mkdir -p $out/bin
-    makeWrapper ${kotatogram-desktop}/bin/kotatogram-desktop $out/bin/kotatogram-desktop \
+    makeWrapper {${kotatogram-desktop},$out}/bin/${kotatogram-desktop.meta.mainProgram} \
       --inherit-argv0 \
       --prefix GIO_EXTRA_MODULES : ${glib-networking}/lib/gio/modules \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ webkitgtk_4_1 ]}
