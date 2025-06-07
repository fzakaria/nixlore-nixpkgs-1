From: "Robert Michael" <email@robertmichael.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: add optin qt6 support
Date: Sat, 07 Jun 2025 00:52:43 +0000
Message-ID: <414613.patch.a08564a5fabc@nixpkgs.nixlore.dev>
In-Reply-To: <414613@nixpkgs.nixlore.dev>
References: <414613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414613/commits/a08564a5fabc512b07a464076d934b67ed25fe5d
X-GitHub-Login: rbtmcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/common.nix           | 10 +++++++++-
 .../networking/browsers/chromium/default.nix          | 11 ++++++++---
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 031ac6d70db7..4ff416497d63 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -98,6 +98,8 @@
   libgcrypt ? null, # cupsSupport
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
   systemd,
+  qt6Support ? false,
+  qt6,
 }:
 
 buildFun:
@@ -311,8 +313,13 @@ let
       ++ lib.optionals (!isElectron) [
         nodejs
         npmHooks.npmConfigHook
+      ]
+      ++ lib.optionals qt6Support [
+        qt6.qtbase
       ];
 
+    ${if qt6Support then "dontWrapQtApps" else null} = true;
+
     depsBuildBuild =
       [
         buildPlatformLlvmStdenv
@@ -815,7 +822,8 @@ let
         if chromiumVersionAtLeast "134" then
           {
             use_qt5 = false;
-            use_qt6 = false;
+            use_qt6 = qt6Support;
+            ${if qt6Support then "moc_qt6_path" else null} = "${qt6.qtbase}/libexec";
           }
         else
           {
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index d8c3cf2e3780..572cbc26d2e6 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -36,6 +36,8 @@
   commandLineArgs ? "",
   pkgsBuildBuild,
   pkgs,
+  qt6Support ? false,
+  qt6,
 }:
 
 let
@@ -78,6 +80,7 @@ let
         cupsSupport
         pulseSupport
         ungoogled
+        qt6Support
         ;
       gnChromium = buildPackages.gn.overrideAttrs (oldAttrs: {
         version = if (upstream-info.deps.gn ? "version") then upstream-info.deps.gn.version else "0";
@@ -137,7 +140,9 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     makeWrapper
     ed
-  ];
+  ] ++ lib.optional qt6Support qt6.wrapQtAppsHook;
+
+  ${if qt6Support then "dontWrapQtApps" else null} = true;
 
   buildInputs = [
     # needed for GSETTINGS_SCHEMAS_PATH
@@ -151,7 +156,7 @@ stdenv.mkDerivation {
 
     # Needed for kerberos at runtime
     libkrb5
-  ];
+  ] ++ lib.optional qt6Support qt6.qtbase;
 
   outputs = [
     "out"
@@ -174,7 +179,7 @@ stdenv.mkDerivation {
     ''
       mkdir -p "$out/bin"
 
-      makeWrapper "${browserBinary}" "$out/bin/chromium" \
+      makeShellWrapper "${browserBinary}" "$out/bin/chromium" ${lib.optionalString qt6Support "\${qtWrapperArgs[@]} "}\
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
         --add-flags ${lib.escapeShellArg commandLineArgs}
 
