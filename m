From: "Andreas" <asamonik@student.tugraz.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expresslrs-configurator: init at 1.7.11
Date: Sat, 24 Aug 2024 14:33:38 +0000
Message-ID: <337022.patch.a5d52180318b@nixpkgs.nixlore.dev>
In-Reply-To: <337022@nixpkgs.nixlore.dev>
References: <337022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337022/commits/a5d52180318ba463671cd257a39808684f8a3a9b
X-GitHub-Login: asamonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../ex/expresslrs-configurator/package.nix    | 87 +++++++++++++++++++
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/ex/expresslrs-configurator/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9eb8792a9400..09d65351e547 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2180,6 +2180,12 @@
     githubId = 29058;
     name = "Mikalai Seva";
   };
+  asamonik = {
+    email = "signup-nixpkgs@asamonik.at";
+    github = "asamonik";
+    githubId = 49288593;
+    name = "Andreas Samonik";
+  };
   asappia = {
     email = "asappia@gmail.com";
     github = "asappia";
diff --git a/pkgs/by-name/ex/expresslrs-configurator/package.nix b/pkgs/by-name/ex/expresslrs-configurator/package.nix
new file mode 100644
index 000000000000..5115c5634862
--- /dev/null
+++ b/pkgs/by-name/ex/expresslrs-configurator/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  electron,
+  asar,
+  git,
+}:
+
+let
+  pname = "expresslrs-configurator";
+  version = "1.7.11";
+  installPath = "share/${pname}";
+  resourcesPath = "${installPath}/resources";
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchzip {
+    url = "https://github.com/ExpressLRS/ExpressLRS-Configurator/releases/download/v${version}/${pname}-${version}.zip";
+    stripRoot = false;
+    hash = "sha256-BIbJzNWjYFbbwCEWoym3g6XBpQGi2owbf2XsQiXwHmw=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+    asar
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = pname;
+      icon = pname;
+      desktopName = "ExpressLRS Configurator";
+      comment = "Configuration tool for ExpressLRS";
+      categories = [
+        "Utility"
+        "Development"
+      ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/${installPath} $out/bin $out/share/icons/hicolor/512x512/apps
+    cp -r $src/locales $src/resources $out/${installPath}/
+    chmod -R u+w $out/${resourcesPath}
+
+    # broken symlink
+    rm -f $out/${resourcesPath}/app.asar.unpacked/node_modules/@serialport/bindings-cpp/build/node_gyp_bins/python3
+    touch $out/${resourcesPath}/app.asar.unpacked/node_modules/@serialport/bindings-cpp/build/node_gyp_bins/python3
+
+    # patch asar absolute paths
+    asar extract $out/${resourcesPath}/app.asar $TMPDIR/app
+    substituteInPlace $TMPDIR/app/dist/main/main.js \
+      --replace-fail 'process.resourcesPath' "'$out/${resourcesPath}'" \
+      --replace-fail '__dirname,"../../devices"' "'$out/${resourcesPath}/devices'" \
+      --replace-fail '__dirname,"../../assets"' "'$out/${resourcesPath}/assets'" \
+      --replace-fail '__dirname,"../../dependencies"' "'$out/${resourcesPath}/dependencies'" \
+      --replace-fail '__dirname,"../","i18n","locales"' "'$out/${resourcesPath}/i18n/locales'" \
+      --replace-fail '__dirname,"../../.erb/dll/preload.js"' '__dirname,"preload.js"'
+    asar pack $TMPDIR/app $out/${resourcesPath}/app.asar
+
+    makeWrapper '${lib.getExe electron}' "$out/bin/${pname}" \
+      --add-flags "$out/${resourcesPath}/app.asar" \
+      --prefix PATH : ${lib.makeBinPath [ git ]} \
+      --set ELECTRON_OVERRIDE_DIST_PATH "${electron}/lib/electron" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto}}"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Cross-platform build & configuration tool for ExpressLRS";
+    homepage = "https://github.com/ExpressLRS/ExpressLRS-Configurator";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ asamonik ];
+    mainProgram = pname;
+  };
+}
