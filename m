From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] lomiri.lomiri-online-accounts: init at 0.20
Date: Sat, 07 Sep 2024 22:01:43 +0000
Message-ID: <340391.patch.36f2c7c403c3@nixpkgs.nixlore.dev>
In-Reply-To: <340391@nixpkgs.nixlore.dev>
References: <340391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340391/commits/36f2c7c403c3cbead541c7a26f42638c8635788b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |  1 +
 .../lomiri-online-accounts/wrapper.nix        | 77 +++++++++++++++++++
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/development/lomiri-online-accounts/wrapper.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index e27259702a18..a8867bec20c0 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -85,6 +85,7 @@ let
       gmenuharness = callPackage ./development/gmenuharness { };
       libusermetrics = callPackage ./development/libusermetrics { };
       lomiri-online-accounts-unwrapped = callPackage ./development/lomiri-online-accounts { };
+      lomiri-online-accounts = callPackage ./development/lomiri-online-accounts/wrapper.nix { };
       qtmir = callPackage ./development/qtmir { };
       trust-store = callPackage ./development/trust-store { };
       u1db-qt = callPackage ./development/u1db-qt { };
diff --git a/pkgs/desktops/lomiri/development/lomiri-online-accounts/wrapper.nix b/pkgs/desktops/lomiri/development/lomiri-online-accounts/wrapper.nix
new file mode 100644
index 000000000000..631caf175016
--- /dev/null
+++ b/pkgs/desktops/lomiri/development/lomiri-online-accounts/wrapper.nix
@@ -0,0 +1,77 @@
+{
+  stdenvNoCC,
+  lib,
+  lndir,
+  lomiri-online-accounts-unwrapped,
+  lomiri-online-accounts-plugins,
+  wrapQtAppsHook,
+  accountsSsoPackages ? [
+    lomiri-online-accounts-plugins
+  ],
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "lomiri-online-accounts";
+  inherit (lomiri-online-accounts-unwrapped) version;
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    lndir
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    lomiri-online-accounts-unwrapped
+  ]
+  ++ accountsSsoPackages;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    lndir ${lomiri-online-accounts-unwrapped}/bin $out/bin
+
+    for inheritedPath in share/applications share/click share/dbus-1/interfaces share/locale; do
+      mkdir -p $out/$inheritedPath
+      lndir ${lomiri-online-accounts-unwrapped}/$inheritedPath $out/$inheritedPath
+    done
+
+    mkdir -p $out/share/dbus-1/services
+    for dbusService in ${lomiri-online-accounts-unwrapped}/share/dbus-1/services/*; do
+      outService=$out/share/dbus-1/services/"$(basename "$dbusService")"
+      cp -v $dbusService $outService
+      substituteInPlace $outService \
+        --replace-fail '${lomiri-online-accounts-unwrapped}' "$out"
+    done
+
+    for mergedPath in share/accounts share/icons share/locale share/lomiri-online-accounts; do
+      for lssPart in ${lomiri-online-accounts-unwrapped} ${lib.strings.concatStringsSep " " accountsSsoPackages}; do
+        if [ -d $lssPart/$mergedPath ]; then
+          mkdir -p $out/$mergedPath
+          lndir $lssPart/$mergedPath $out/$mergedPath
+        fi
+      done
+    done
+
+    runHook postInstall
+  '';
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    qtWrapperArgs+=(
+      --set NIX_LOA_PLUGIN_DIR_PREFIX "$out/share"
+      --set NIX_LOA_PRIVATE_MODULE_DIR_PREFIX "$out/lib"
+    )
+  '';
+
+  meta = lomiri-online-accounts-unwrapped.meta // {
+    description = "${lomiri-online-accounts-unwrapped.meta.description} (wrapped)";
+    priority = (lomiri-online-accounts-unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
+  };
+})
