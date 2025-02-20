From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lomiri.lomiri-indicator-transfer: init at 1.2.0
Date: Thu, 20 Feb 2025 22:36:29 +0000
Message-ID: <383771.patch.35626d13c540@nixpkgs.nixlore.dev>
In-Reply-To: <383771@nixpkgs.nixlore.dev>
References: <383771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383771/commits/35626d13c5407f57a5741bf6f9c71fcac5d9ee2b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ayatana-indicators.nix            |  1 +
 pkgs/desktops/lomiri/default.nix              |  1 +
 .../lomiri-indicator-transfer/wrapper.nix     | 98 +++++++++++++++++++
 3 files changed, 100 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/services/lomiri-indicator-transfer/wrapper.nix

diff --git a/nixos/tests/ayatana-indicators.nix b/nixos/tests/ayatana-indicators.nix
index 3c11740ae036..7875197a56f5 100644
--- a/nixos/tests/ayatana-indicators.nix
+++ b/nixos/tests/ayatana-indicators.nix
@@ -43,6 +43,7 @@ in
           ]
           ++ (with pkgs.lomiri; [
             lomiri-indicator-network
+            lomiri-indicator-transfer
             lomiri-telephony-service
           ]);
       };
diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 53a75277e21a..1dc21dd7c57a 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -68,6 +68,7 @@ let
       lomiri-indicator-transfer-buteo =
         callPackage ./services/lomiri-indicator-transfer/plugins/lomiri-indicator-transfer-buteo.nix
           { };
+      lomiri-indicator-transfer = callPackage ./services/lomiri-indicator-transfer/wrapper.nix { };
       lomiri-polkit-agent = callPackage ./services/lomiri-polkit-agent { };
       lomiri-telephony-service = callPackage ./services/lomiri-telephony-service { };
       lomiri-thumbnailer = callPackage ./services/lomiri-thumbnailer { };
diff --git a/pkgs/desktops/lomiri/services/lomiri-indicator-transfer/wrapper.nix b/pkgs/desktops/lomiri/services/lomiri-indicator-transfer/wrapper.nix
new file mode 100644
index 000000000000..3dd2f93a5279
--- /dev/null
+++ b/pkgs/desktops/lomiri/services/lomiri-indicator-transfer/wrapper.nix
@@ -0,0 +1,98 @@
+{
+  stdenvNoCC,
+  lib,
+  nixosTests,
+  glib,
+  lndir,
+  lomiri-indicator-transfer-unwrapped,
+  lomiri-indicator-transfer-buteo,
+  wrapGAppsHook3,
+  wrapQtAppsHook,
+  plugins ? [
+    lomiri-indicator-transfer-buteo
+  ],
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "lomiri-indicator-transfer";
+  inherit (lomiri-indicator-transfer-unwrapped) version;
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    lndir
+    wrapGAppsHook3
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    glib # schema hook
+    lomiri-indicator-transfer-unwrapped
+  ] ++ plugins;
+
+  installPhase = ''
+    runHook preInstall
+
+    for inheritedPath in share/ayatana; do
+      mkdir -p $out/$inheritedPath
+      lndir ${lomiri-indicator-transfer-unwrapped}/$inheritedPath $out/$inheritedPath
+    done
+
+    for updatedFile in \
+      etc/xdg/autostart/lomiri-indicator-transfer.desktop \
+      share/systemd/user/lomiri-indicator-transfer.service
+    do
+      mkdir -p "$(dirname $out/$updatedFile)"
+      cp ${lomiri-indicator-transfer-unwrapped}/$updatedFile $out/$updatedFile
+      substituteInPlace $out/$updatedFile \
+        --replace-fail '${lomiri-indicator-transfer-unwrapped}' "$out"
+    done
+
+    for mergedPath in libexec/lomiri-indicator-transfer share/locale; do
+      mkdir -p $out/$mergedPath
+      for lssPart in ${lomiri-indicator-transfer-unwrapped} ${lib.strings.concatStringsSep " " plugins}; do
+        lndir $lssPart/$mergedPath $out/$mergedPath
+      done
+    done
+
+    runHook postInstall
+  '';
+
+  # Both apply wrapping to solibs in libexec
+  dontWrapGApps = true;
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    qtWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+      --set LOMIRI_INDICATOR_TRANSFER_PLUGINDIR "$out"
+    )
+  '';
+
+  postFixup = ''
+    wrapQtApp $out/libexec/lomiri-indicator-transfer/lomiri-indicator-transfer-service
+  '';
+
+  passthru = {
+    ayatana-indicators = {
+      lomiri-indicator-transfer = [ "lomiri" ];
+    };
+    tests.vm = nixosTests.ayatana-indicators;
+  };
+
+  meta = {
+    inherit (lomiri-indicator-transfer-unwrapped.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      platforms
+      ;
+    description = lomiri-indicator-transfer-unwrapped.meta.description + " (wrapped)";
+    priority = (lomiri-indicator-transfer-unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
+  };
+})
