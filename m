From: "Elias Ainsworth" <pilum-murialis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mamelon: init at 1
Date: Mon, 23 Sep 2024 16:09:35 +0000
Message-ID: <343995.patch.22e456e34b5c@nixpkgs.nixlore.dev>
In-Reply-To: <343995@nixpkgs.nixlore.dev>
References: <343995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343995/commits/22e456e34b5cf19a767d2f3b1a7c70013361cfd9
X-GitHub-Login: Elias-Ainsworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/mamelon/default.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/pkgs/data/fonts/mamelon/default.nix b/pkgs/data/fonts/mamelon/default.nix
index e31fdcda1e07..18f0edf9171c 100644
--- a/pkgs/data/fonts/mamelon/default.nix
+++ b/pkgs/data/fonts/mamelon/default.nix
@@ -1,3 +1,4 @@
+<<<<<<< HEAD
 {
   lib,
   stdenvNoCC,
@@ -33,3 +34,41 @@ stdenvNoCC.mkDerivation {
     maintainers = [ ];
   };
 }
+||||||| parent of 78ed81bc7be (mamelon: init at 1)
+=======
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "Mamelon-Hi-Regular";
+  version = "1";
+
+  src = fetchzip {
+    url = "https://moji-waku.com/download/mamelon_hireg.zip";
+    hash = "sha256-ngnzxjWH8nagpDnSBHas0aVfGrOCjS5i6SS7loKi9E8=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/opentype
+    mv *.otf $out/share/fonts/opentype
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Mamelon Hi-Regular";
+    longDescription = ''
+      マメロン Hi Regularは、デジタル時代の日常語と俗語の文章表現の視覚化と共有を目的とした書体です。令和2年の昨今、スマホやタブレット端末、PC環境では明朝体やゴシック体を用いることがもっぱら。そこに「丸形書体」という選択肢を導入することで、これまでアナログとデジタルの間で抜け落ちてしまっていた感情表現や、漢字が多いだけで苦痛と感じる状況に何かしらの変化が生まれることを期待しています。
+    '';
+    homepage = "https://moji-waku.com";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = [ "elias-ainsworth" ];
+  };
+}
+>>>>>>> 78ed81bc7be (mamelon: init at 1)
