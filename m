From: "Cazim Hysi" <cazim.hysi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dungeondraft: init at 1.1.0.6
Date: Sun, 09 Jun 2024 14:51:06 +0000
Message-ID: <318542.patch.4439ac20fc7f@nixpkgs.nixlore.dev>
In-Reply-To: <318542@nixpkgs.nixlore.dev>
References: <318542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318542/commits/4439ac20fc7f7f1b792a81b2c53ebb07efb466e2
X-GitHub-Login: chysi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dungeondraft/package.nix | 77 ++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/du/dungeondraft/package.nix

diff --git a/pkgs/by-name/du/dungeondraft/package.nix b/pkgs/by-name/du/dungeondraft/package.nix
new file mode 100644
index 000000000000..2b67bedaa343
--- /dev/null
+++ b/pkgs/by-name/du/dungeondraft/package.nix
@@ -0,0 +1,77 @@
+{ lib
+, stdenv
+, requireFile
+, autoPatchelfHook
+, makeWrapper
+, dpkg
+, alsaLib
+, eudev
+, gnome
+, libglvnd
+, krb5
+, mono
+, pulseaudio
+, xorg
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dungeondraft";
+  version = "1.1.0.6";
+
+  src = requireFile {
+    name = "Dungeondraft-${version}-Linux64.deb";
+    url = "https://dungeondraft.net/";
+    hash = "sha256-ffT2zOQWKb6W6dQGuKbfejNCl6dondo4CB6JKTReVDs=";
+  };
+  sourceRoot = ".";
+  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc .";
+
+  dontConfigure = true;
+  dontBuild = true;
+  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
+  buildInputs = [
+    alsaLib
+    eudev
+    gnome.zenity
+    libglvnd
+    krb5
+    pulseaudio
+    xorg.libX11
+    xorg.libXcursor
+    xorg.libXext
+    xorg.libXi
+    xorg.libXinerama
+    xorg.libXrandr
+    xorg.libXrender
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp -R usr/share opt $out/
+    substituteInPlace \
+      $out/share/applications/Dungeondraft.desktop \
+      --replace /opt/ $out/opt/
+    ln -s $out/opt/Dungeondraft/Dungeondraft.x86_64 $out/bin/${meta.mainProgram}
+    rm -rf $out/opt/Dungeondraft/data_Dungeondraft/Mono/
+    ln -s ${mono.out} $out/opt/Dungeondraft/data_Dungeondraft/Mono
+    runHook postInstall
+  '';
+
+
+  ldpath = lib.makeLibraryPath buildInputs
+    + lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux")
+      (":" + lib.makeSearchPathOutput "lib" "lib64" buildInputs);
+  path = lib.makeBinPath buildInputs;
+  postFixup = "wrapProgram $out/bin/${meta.mainProgram} --set LD_LIBRARY_PATH ${ldpath} --set PATH ${path}";
+
+  meta = with lib; {
+    homepage = "https://dungeondraft.net/";
+    description = "A mapmaking tool for Tabletop Roleplaying Games, designed for dungeon scale";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ chysi ];
+    mainProgram = "Dungeondraft.x86_64";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
