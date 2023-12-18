From: "arthsmn" <arth.sh@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lilypond-with-fonts: fix font's permissions
Date: Mon, 18 Dec 2023 23:46:44 +0000
Message-ID: <275300.patch.213eabf52c5d@nixpkgs.nixlore.dev>
In-Reply-To: <275300@nixpkgs.nixlore.dev>
References: <275300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275300/commits/213eabf52c5d9db2fe759ca96bdedb7a322d9930
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/lilypond/fonts.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/lilypond/fonts.nix b/pkgs/misc/lilypond/fonts.nix
index d87e06235717..a23f7125f385 100644
--- a/pkgs/misc/lilypond/fonts.nix
+++ b/pkgs/misc/lilypond/fonts.nix
@@ -22,12 +22,12 @@ let
 
         for font in {otf,supplementary-fonts,supplementary-files}/**/*.{o,t}tf; do
           echo $font
-          install -Dt "$fontsdir/otf" -m755 "$font"
+          install -Dt "$fontsdir/otf" -m644 "$font"
         done
 
         install -m755 -d "$fontsdir/svg"
         for font in svg/**.{svg,woff}; do
-          install -Dt "$fontsdir/svg" -m755 "$font"
+          install -Dt "$fontsdir/svg" -m644 "$font"
         done
       '';
 
