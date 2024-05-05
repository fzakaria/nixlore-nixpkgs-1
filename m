From: "paladhammika" <paladhammika@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] change file name
Date: Sun, 05 May 2024 06:10:40 +0000
Message-ID: <309198.patch.7ddf0288ac50@nixpkgs.nixlore.dev>
In-Reply-To: <309198@nixpkgs.nixlore.dev>
References: <309198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309198/commits/7ddf0288ac50bf3fcca599a5cc51e329219cac6a
X-GitHub-Login: paladhammika
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ti/tipitaka-pali-reader/default.nix       | 54 -------------------
 .../ti/tipitaka-pali-reader/package.nix       | 54 +++++++++++++++++++
 2 files changed, 54 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/by-name/ti/tipitaka-pali-reader/default.nix
 create mode 100644 pkgs/by-name/ti/tipitaka-pali-reader/package.nix

diff --git a/pkgs/by-name/ti/tipitaka-pali-reader/default.nix b/pkgs/by-name/ti/tipitaka-pali-reader/default.nix
deleted file mode 100644
index 0eca0f4f1bf1..000000000000
--- a/pkgs/by-name/ti/tipitaka-pali-reader/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ appimageTools, fetchurl, lib, libXdmcp, libXtst }:
-
-let
-  pname = "tipitaka-pali-reader";
-  version = "2.6.1+72";
-  src = fetchurl {
-    url = "https://github.com/bksubhuti/tipitaka-pali-reader/releases/download/v2.6.1%2B72/tipitaka_pali_reader.AppImage";
-    name = "${version}-tipitaka_pali_reader.AppImage";
-    sha256 = "U8hu9mk0tezF/S4GqYFLTK1KvvvangiExMT84b0TsL4=";
-  };
-
-  appimageContents = appimageTools.extractType2 { inherit pname version src; };
-
-in
-appimageTools.wrapType2 {
-
-  inherit pname version src;
-
-  extraPkgs = pkgs: with pkgs; [
-
-    libXdmcp
-    libXtst
-    libdatrie
-    libepoxy
-    libselinux
-    libsepol
-    libthai
-    libxkbcommon
-    sqlite
-
-  ];
-
-  extraInstallCommands = ''
-
-    install -m 444 -D ${appimageContents}/tipitaka_pali_reader.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/tipitaka_pali_reader.desktop \
-      --replace-warn 'Exec=tipitaka_pali_reader' 'Exec=${pname}'
-
-    cp -r ${appimageContents}/logo.png $out/share
-
-    mkdir -p $out/etc/udev/rules.d
-
-    echo 'KERNEL=="hidraw*", SUBSYSTEM=="hidraw", MODE="0666", TAG+="uaccess", TAG+="udev-acl"' > $out/etc/udev/rules.d/92-viia.rules
-
-  '';
-
-  meta = with lib; {
-    description = "Reader with built-in dictionary for the Theravāda Buddhist Tipitaka";
-    homepage = "https://americanmonk.org/tipitaka-pali-reader/";
-    license = licenses.gpl3;
-    mainProgram = "tipitaka-pali-reader";
-    maintainers = with maintainers; [ paladhammika ];
-  };
-}
diff --git a/pkgs/by-name/ti/tipitaka-pali-reader/package.nix b/pkgs/by-name/ti/tipitaka-pali-reader/package.nix
new file mode 100644
index 000000000000..0eca0f4f1bf1
--- /dev/null
+++ b/pkgs/by-name/ti/tipitaka-pali-reader/package.nix
@@ -0,0 +1,54 @@
+{ appimageTools, fetchurl, lib, libXdmcp, libXtst }:
+
+let
+  pname = "tipitaka-pali-reader";
+  version = "2.6.1+72";
+  src = fetchurl {
+    url = "https://github.com/bksubhuti/tipitaka-pali-reader/releases/download/v2.6.1%2B72/tipitaka_pali_reader.AppImage";
+    name = "${version}-tipitaka_pali_reader.AppImage";
+    sha256 = "U8hu9mk0tezF/S4GqYFLTK1KvvvangiExMT84b0TsL4=";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+
+in
+appimageTools.wrapType2 {
+
+  inherit pname version src;
+
+  extraPkgs = pkgs: with pkgs; [
+
+    libXdmcp
+    libXtst
+    libdatrie
+    libepoxy
+    libselinux
+    libsepol
+    libthai
+    libxkbcommon
+    sqlite
+
+  ];
+
+  extraInstallCommands = ''
+
+    install -m 444 -D ${appimageContents}/tipitaka_pali_reader.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/tipitaka_pali_reader.desktop \
+      --replace-warn 'Exec=tipitaka_pali_reader' 'Exec=${pname}'
+
+    cp -r ${appimageContents}/logo.png $out/share
+
+    mkdir -p $out/etc/udev/rules.d
+
+    echo 'KERNEL=="hidraw*", SUBSYSTEM=="hidraw", MODE="0666", TAG+="uaccess", TAG+="udev-acl"' > $out/etc/udev/rules.d/92-viia.rules
+
+  '';
+
+  meta = with lib; {
+    description = "Reader with built-in dictionary for the Theravāda Buddhist Tipitaka";
+    homepage = "https://americanmonk.org/tipitaka-pali-reader/";
+    license = licenses.gpl3;
+    mainProgram = "tipitaka-pali-reader";
+    maintainers = with maintainers; [ paladhammika ];
+  };
+}
