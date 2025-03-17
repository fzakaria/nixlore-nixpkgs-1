From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] defold: init at 1.9.8
Date: Mon, 17 Mar 2025 22:55:52 +0000
Message-ID: <390803.patch.364e8baa778d@nixpkgs.nixlore.dev>
In-Reply-To: <390803@nixpkgs.nixlore.dev>
References: <390803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390803/commits/364e8baa778d15f0a492a835cc5cd08d45e01b46
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                   |   7 ++
 pkgs/by-name/de/defold/package.nix | 107 +++++++++++++++++++++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 pkgs/by-name/de/defold/package.nix

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 44fca61afbbd..d60178ee0501 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -445,6 +445,13 @@ lib.mapAttrs mkLicense ({
     fullName = "curl License";
   };
 
+  defold = {
+    fullName = "Defold License";
+    url = "https://defold.com/license";
+    free = false;
+    redistributable = true;
+  };
+
   doc = {
     spdxId = "DOC";
     fullName = "DOC License";
diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
new file mode 100644
index 000000000000..fa9fcec5bdac
--- /dev/null
+++ b/pkgs/by-name/de/defold/package.nix
@@ -0,0 +1,107 @@
+{
+  autoPatchelfHook,
+  fetchFromGitHub,
+  fetchzip,
+  lib,
+  libarchive,
+  makeDesktopItem,
+  makeWrapper,
+  stdenv,
+  alsa-lib,
+  glib,
+  gtk3,
+  jdk,
+  libgcc,
+  libGL,
+  xorg,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "defold";
+  version = "1.9.8";
+
+  src =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      fetchzip {
+        url = "https://github.com/defold/defold/releases/download/${finalAttrs.version}/Defold-x86_64-linux.zip";
+        hash = "sha256-Pn7jNw8oFZfgn5vHuJ3H9n+6YQ9cTev9ntDFrCiJI9s=";
+      }
+    else
+      throw "Unsupported system: ${stdenv.hostPlatform.system}";
+
+  nativeBuildInputs = [
+    makeWrapper
+    libarchive
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    glib
+    gtk3
+    jdk
+    libgcc.lib
+    libGL
+    xorg.libX11
+    xorg.libXext
+    xorg.libXi
+    xorg.libXrender
+    xorg.libXtst
+    xorg.libXxf86vm
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  doCheck = false;
+
+  # https://github.com/defold/defold/blob/67542769598a1b794877c96f740f3f527f63f491/editor/src/clj/editor/app_view.clj#L2748
+  desktopItem = makeDesktopItem {
+    name = "Defold";
+    desktopName = "Defold";
+    comment = "An out of the box, turn-key solution for multi-platform game development";
+    terminal = false;
+    type = "Application";
+    startupWMClass = "com.defold.editor.Start";
+    categories = [
+      "Game"
+      "Development"
+      "IDE"
+    ];
+    startupNotify = true;
+    exec = "Defold";
+    icon = "defold";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt
+    cp -r . $out/opt/Defold
+
+    wrapProgram $out/opt/Defold/Defold \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
+
+    makeWrapper $out/opt/Defold/Defold $out/bin/Defold
+
+    bsdtar -xf packages/defold-*.jar --strip-components 2 icons/document.iconset
+
+    install -Dm444 icon_16x16.png $out/share/icons/hicolor/16x16/apps/defold.png
+    install -Dm444 icon_16x16@2x.png $out/share/icons/hicolor/32x32/apps/defold.png
+    install -Dm444 icon_32x32@2x.png $out/share/icons/hicolor/64x64/apps/defold.png
+    install -Dm444 icon_128x128.png $out/share/icons/hicolor/128x128/apps/defold.png
+    install -Dm444 icon_256x256.png $out/share/icons/hicolor/256x256/apps/defold.png
+    install -Dm444 icon_256x256@2x.png $out/share/icons/hicolor/512x512/apps/defold.png
+    install -Dm444 -t $out/share/applications $desktopItem/share/applications/Defold.desktop
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Defold is a completely free to use game engine for development of desktop, mobile and web games";
+    homepage = "https://github.com/defold/defold";
+    mainProgram = "Defold";
+    license = with licenses; [ defold ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ musjj ];
+  };
+})
