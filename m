From: "slavachertanovo" <56188502+slavachertanovo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create default.nix
Date: Fri, 28 Jun 2024 00:28:35 +0000
Message-ID: <323048.patch.006424d93ee8@nixpkgs.nixlore.dev>
In-Reply-To: <323048@nixpkgs.nixlore.dev>
References: <323048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323048/commits/006424d93ee8df96dcc1f12224e0afad42e3ebf8
X-GitHub-Login: slavachertanovo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/firmware/iwleeprom/default.nix      | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/os-specific/linux/firmware/iwleeprom/default.nix

diff --git a/pkgs/os-specific/linux/firmware/iwleeprom/default.nix b/pkgs/os-specific/linux/firmware/iwleeprom/default.nix
new file mode 100644
index 000000000000..b663ae17c5b6
--- /dev/null
+++ b/pkgs/os-specific/linux/firmware/iwleeprom/default.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  pkgs,
+  lib,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  name = "iwleeprom";
+  version = "unstable-2024-05-02";
+  src = fetchFromGitHub {
+    owner = "abajk";
+    repo = "iwleeprom";
+    rev = "1030c95fbeb1fa5f45db1c2b96f2e93a3ce1c1a0";
+    sha256 = "sha256-3U+VdVXqA/261zB6rKGU1ZivYzjl1ri8NqFnU3di8+A=";
+  };
+
+  nativeBuildInputs = with pkgs; [ gzip ];
+
+  buildPhase = ''
+    mkdir obj
+    $CC -Wall  -c -o obj/iwlio.o iwlio.c
+    $CC -Wall  -c -o obj/ath5kio.o ath5kio.c
+    $CC -Wall  -c -o obj/ath9kio.o ath9kio.c
+    $CC -Wall  -c -o obj/iwleeprom.o iwleeprom.c
+    $CC -Wall  -o iwleeprom obj/iwleeprom.o obj/iwlio.o obj/ath5kio.o obj/ath9kio.o
+    rm -r obj
+    gzip -c iwleeprom.8 > iwleeprom.8.gz
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/man/man8
+    install -m 755 iwleeprom $out/bin
+    install -m 644 iwleeprom.8.gz $out/share/man/man8
+  '';
+
+  meta = with lib; {
+    description = "EEPROM reader/writer for Intel and Atheros wifi cards";
+    longDescription = "EEPROM reader/writer for Intel (iwlio) and Atheros (ath5k, ath9k) wifi cards. May require iomem=relaxed";
+    homepage = "https://code.google.com/archive/p/iwleeprom/";
+    changelog = "https://code.google.com/archive/p/iwleeprom/source/default/commits";
+    license = licenses.gpl2;
+    platforms = platforms.all;
+  };
+}
