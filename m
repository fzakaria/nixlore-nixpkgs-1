From: "Elias Ainsworth" <pilum-murialis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mamelon: init at 3.3.5
Date: Mon, 23 Sep 2024 16:09:34 +0000
Message-ID: <343995.patch.4a1bbcc25975@nixpkgs.nixlore.dev>
In-Reply-To: <343995@nixpkgs.nixlore.dev>
References: <343995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343995/commits/4a1bbcc25975482def2af698c271a70aba0ce2f8
X-GitHub-Login: Elias-Ainsworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/mamelon/default.nix | 35 +++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/data/fonts/mamelon/default.nix

diff --git a/pkgs/data/fonts/mamelon/default.nix b/pkgs/data/fonts/mamelon/default.nix
new file mode 100644
index 000000000000..e31fdcda1e07
--- /dev/null
+++ b/pkgs/data/fonts/mamelon/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "Mamelon";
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
+    maintainers = [ ];
+  };
+}
