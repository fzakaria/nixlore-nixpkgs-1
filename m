From: "Dietmar Winkler" <dietmar.winkler@dwe.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vokoscreen-ng: 4.0.0 -> 4.2.0
Date: Wed, 25 Sep 2024 18:32:47 +0000
Message-ID: <344495.patch.8b8fd74b2329@nixpkgs.nixlore.dev>
In-Reply-To: <344495@nixpkgs.nixlore.dev>
References: <344495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344495/commits/8b8fd74b2329c919d60a75aa6167b0e5b077f507
X-GitHub-Login: dietmarw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vokoscreen-ng/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/vokoscreen-ng/default.nix b/pkgs/applications/video/vokoscreen-ng/default.nix
index d105849dba35..29b6c2c712d3 100644
--- a/pkgs/applications/video/vokoscreen-ng/default.nix
+++ b/pkgs/applications/video/vokoscreen-ng/default.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vokoscreen-ng";
-  version = "4.0.0";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "vkohaupt";
     repo = "vokoscreenNG";
     rev = version;
-    hash = "sha256-Y6+R18Gf3ShqhsmZ4Okx02fSOOyilS6iKU5FW9wpxvY=";
+    hash = "sha256-PLgKOdSx0Kdobex5KaeCxWcindHEN9p4+xaVN/gr7Pk=";
   };
 
   qmakeFlags = [ "src/vokoscreenNG.pro" ];
@@ -48,6 +48,10 @@ stdenv.mkDerivation rec {
       --replace lrelease-qt5 lrelease
   '';
 
+  preBuild = ''
+    lrelease src/language/*.ts
+  '';
+
   postInstall = ''
     mkdir -p $out/bin $out/share/applications $out/share/icons
     cp ./vokoscreenNG $out/bin/
