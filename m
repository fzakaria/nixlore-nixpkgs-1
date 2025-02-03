From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vista-fonts-chs: add missing hooks
Date: Mon, 03 Feb 2025 08:08:16 +0000
Message-ID: <379048.patch.1a01ddec3a40@nixpkgs.nixlore.dev>
In-Reply-To: <379048@nixpkgs.nixlore.dev>
References: <379048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379048/commits/1a01ddec3a4006ce58537011e82a328514c3aee0
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vista-fonts-chs/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vista-fonts-chs/package.nix b/pkgs/by-name/vi/vista-fonts-chs/package.nix
index 70491300ea74..bbac976571e5 100644
--- a/pkgs/by-name/vi/vista-fonts-chs/package.nix
+++ b/pkgs/by-name/vi/vista-fonts-chs/package.nix
@@ -13,16 +13,22 @@ stdenvNoCC.mkDerivation {
     url = "https://web.archive.org/web/20161221192937if_/http://download.microsoft.com/download/d/6/e/d6e2ff26-5821-4f35-a18b-78c963b1535d/VistaFont_CHS.EXE";
     # Alternative mirror:
     # http://www.eeo.cn/download/font/VistaFont_CHS.EXE
-    sha256 = "1qwm30b8aq9piyqv07hv8b5bac9ms40rsdf8pwix5dyk8020i8xi";
+    hash = "sha256-saMIBEDTt9Ijv8g1nQHRNTG1ykIbHrCxjzdhhRYYleM=";
   };
 
   nativeBuildInputs = [ cabextract ];
 
   unpackPhase = ''
+    runHook preUnpack
+
     cabextract --lowercase --filter '*.TTF' $src
+
+    runHook postUnpack
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/fonts/truetype
     cp *.ttf $out/share/fonts/truetype
 
@@ -31,6 +37,8 @@ stdenvNoCC.mkDerivation {
     mkdir -p $out/etc/fonts/conf.d
     substitute ${./no-op.conf} $out/etc/fonts/conf.d/30-msyahei.conf \
       --subst-var-by fontname "Microsoft YaHei"
+
+    runHook postInstall
   '';
 
   meta = {
