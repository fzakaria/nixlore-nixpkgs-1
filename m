From: "sengedev" <136069154+sengedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create Typora repository for Chinese repo
Date: Thu, 05 Jun 2025 09:32:01 +0000
Message-ID: <414183.patch.3c51ac9ff30b@nixpkgs.nixlore.dev>
In-Reply-To: <414183@nixpkgs.nixlore.dev>
References: <414183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414183/commits/3c51ac9ff30bc686c8dab65bd5182865c60271cb
X-GitHub-Login: chickun-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typoracn/package.nix | 140 +++++++++++++++++++++++++++
 1 file changed, 140 insertions(+)
 create mode 100644 pkgs/by-name/ty/typoracn/package.nix

diff --git a/pkgs/by-name/ty/typoracn/package.nix b/pkgs/by-name/ty/typoracn/package.nix
new file mode 100644
index 000000000000..e5d5829347b7
--- /dev/null
+++ b/pkgs/by-name/ty/typoracn/package.nix
@@ -0,0 +1,140 @@
+{
+  stdenv,
+  fetchurl,
+  dpkg,
+  lib,
+  glib,
+  nss,
+  nspr,
+  cups,
+  dbus,
+  libdrm,
+  gtk3,
+  pango,
+  cairo,
+  libxkbcommon,
+  libgbm,
+  expat,
+  alsa-lib,
+  buildFHSEnv,
+  writeTextFile,
+}:
+
+let
+  pname = "typora";
+  version = "1.10.8";
+  src = fetchurl {
+    url = "https://download.typoraio.cn/linux/typora_${version}_amd64.deb";
+    hash = "sha256-7auxTtdVafvM2fIpQVvEey1Q6eLVG3mLdjdZXcqSE/Q=";
+  };
+
+  typoraBase = stdenv.mkDerivation {
+    inherit pname version src;
+
+    nativeBuildInputs = [ dpkg ];
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/bin $out/share
+      mv usr/share $out
+      ln -s $out/share/typora/Typora $out/bin/Typora
+
+      runHook postInstall
+    '';
+  };
+
+  typoraFHS = buildFHSEnv {
+    pname = "typora-fhs";
+    inherit version;
+    targetPkgs =
+      pkgs:
+      (with pkgs; [
+        typoraBase
+        udev
+        alsa-lib
+        glib
+        nss
+        nspr
+        atk
+        cups
+        dbus
+        gtk3
+        libdrm
+        pango
+        cairo
+        libgbm
+        libGL
+        expat
+        libxkbcommon
+      ])
+      ++ (with pkgs.xorg; [
+        libX11
+        libXcursor
+        libXrandr
+        libXcomposite
+        libXdamage
+        libXext
+        libXfixes
+        libxcb
+      ]);
+    runScript = ''
+      Typora "$@"
+    '';
+  };
+
+  launchScript = writeTextFile {
+    name = "typora-launcher";
+    executable = true;
+    text = ''
+      #!${stdenv.shell}
+
+      # Configuration directory setup
+      XDG_CONFIG_HOME=''${XDG_CONFIG_HOME:-~/.config}
+      TYPORA_CONFIG_DIR="$XDG_CONFIG_HOME/Typora"
+      TYPORA_DICT_DIR="$TYPORA_CONFIG_DIR/typora-dictionaries"
+
+      # Create config directories with proper permissions
+      mkdir -p "$TYPORA_DICT_DIR"
+      chmod 755 "$TYPORA_CONFIG_DIR"
+      chmod 755 "$TYPORA_DICT_DIR"
+
+      # Read user flags if they exist
+      if [ -f "$XDG_CONFIG_HOME/typora-flags.conf" ]; then
+        TYPORA_USER_FLAGS="$(sed 's/#.*//' "$XDG_CONFIG_HOME/typora-flags.conf" | tr '\n' ' ')"
+      fi
+
+      exec ${typoraFHS}/bin/typora-fhs "$@" $TYPORA_USER_FLAGS
+    '';
+  };
+
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    ln -s ${launchScript} $out/bin/typora
+    ln -s ${typoraBase}/share/ $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Markdown editor, a markdown reader, build by Chinese repository.";
+    homepage = "https://typoraio.cn/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ npulidomateo ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "typora";
+  };
+}
