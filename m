From: "Wanten" <WantenMN@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fcitx5-custom-pinyin-dictionary: init at 20240101
Date: Wed, 24 Jan 2024 11:17:14 +0000
Message-ID: <283481.patch.36846fb098d7@nixpkgs.nixlore.dev>
In-Reply-To: <283481@nixpkgs.nixlore.dev>
References: <283481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283481/commits/36846fb098d77b7618216d8bc86492dd3b35b614
X-GitHub-Login: WantenMN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcitx5-custom-pinyin-dictionary/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-custom-pinyin-dictionary/package.nix b/pkgs/by-name/fc/fcitx5-custom-pinyin-dictionary/package.nix
new file mode 100644
index 000000000000..bbdcd7f2c7af
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-custom-pinyin-dictionary/package.nix
@@ -0,0 +1,27 @@
+{ lib, fetchurl, stdenv }:
+
+stdenv.mkDerivation {
+  pname = "fcitx5-custom-pinyin-dictionary";
+  version = "20240101";
+
+  src = fetchurl {
+    url = "https://github.com/wuhgit/CustomPinyinDictionary/releases/download/assets/CustomPinyinDictionary_Fcitx_20240101.tar.gz";
+    hash = "sha256-8rgPHf4JvndWVUbSoOxMZAHrjRmzdGRJciplXnPCw3M=";
+  };
+
+  unpackPhase = ''
+    tar -xf $src
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/fcitx5/pinyin/dictionaries/
+    cp CustomPinyinDictionary_Fcitx.dict $out/share/fcitx5/pinyin/dictionaries/
+  '';
+
+  meta = with lib; {
+    description = "Custom Pinyin Dictionary for Fcitx. Please log out or reboot to apply the dictionary changes.";
+    homepage = " https://github.com/wuhgit/CustomPinyinDictionary ";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Wanten ];
+  };
+}
