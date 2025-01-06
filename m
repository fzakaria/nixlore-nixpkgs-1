From: "NeverBehave" <git@never.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wifiman: fix daemon state management, WireGuard tunnel, and TLS
Date: Mon, 06 Jan 2025 21:22:40 +0000
Message-ID: <371556.patch.685fa7c22ac2@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556/commits/685fa7c22ac2592c66565d85268ba36f02a13cd7
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Create daemon wrapper that copies binary to /var/lib/wifiman/ so
  /proc/self/exe resolves to a writable directory for runtime state
- Add wg wrapper to filter "wg show interfaces" to wifiman-managed
  interfaces only, fixing tunnel monitoring with other WG interfaces
- Set GIO_EXTRA_MODULES for glib-networking TLS support in WebKitGTK
- Add missing PATH dependencies (bash, coreutils, iproute2, iw, etc.)
- Copy .env config files instead of symlinking for runtime writability

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/wi/wifiman/package.nix | 123 ++++++++++++++++++++++------
 1 file changed, 96 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/wi/wifiman/package.nix b/pkgs/by-name/wi/wifiman/package.nix
index 3291be6d55df..e9d50dc1a3c8 100644
--- a/pkgs/by-name/wi/wifiman/package.nix
+++ b/pkgs/by-name/wi/wifiman/package.nix
@@ -1,21 +1,26 @@
 {
   autoPatchelfHook,
+  bash,
+  coreutils,
   desktop-file-utils,
   dpkg,
   fetchurl,
+  glib-networking,
+  iproute2,
   iw,
-  net-tools,
   lib,
   libayatana-appindicator,
   makeWrapper,
+  net-tools,
   stdenv,
   webkitgtk_4_1,
   wirelesstools,
+  xdg-utils,
 }:
 
 stdenv.mkDerivation rec {
-  version = "1.2.8";
   pname = "wifiman";
+  version = "1.2.8";
 
   src = fetchurl {
     url = "https://desktop.wifiman.com/wifiman-desktop-${version}-amd64.deb";
@@ -28,39 +33,103 @@ stdenv.mkDerivation rec {
     makeWrapper
   ];
 
+  # Only libraries needed for autoPatchelfHook (the desktop binary links against these)
   buildInputs = [
-    desktop-file-utils
-    iw
-    net-tools
     libayatana-appindicator
     webkitgtk_4_1
-    wirelesstools
   ];
 
-  installPhase = ''
-    mv usr $out
-    # Wrap the service binary
-    makeWrapper $out/lib/wifiman-desktop/wifiman-desktopd $out/bin/wifiman-desktopd \
-      --prefix PATH : ${
-      lib.makeBinPath [
+  installPhase =
+    let
+      daemonPath = lib.makeBinPath [
+        bash
+        coreutils
+        iproute2
         iw
         net-tools
         wirelesstools
-      ]
-    }
-    # Wrap the desktop binary
-    wrapProgram $out/bin/wifiman-desktop \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          desktop-file-utils
-        ]
-      } \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          libayatana-appindicator
-        ]
-      }
-  '';
+      ];
+    in
+    ''
+      runHook preInstall
+
+      mv usr $out
+
+      # The daemon resolves /proc/self/exe to find its working directory and
+      # writes state (logs, configs, device data) there. Since the nix store
+      # is read-only, this wrapper copies the binary to a writable location
+      # and symlinks the read-only companion files.
+      printf '#!%s\n' "${bash}/bin/bash" > $out/bin/wifiman-desktopd
+      cat >> $out/bin/wifiman-desktopd << 'ENDSCRIPT'
+set -euo pipefail
+
+WIFIMAN_STATE_DIR="''${WIFIMAN_STATE_DIR:-/var/lib/wifiman}"
+mkdir -p "$WIFIMAN_STATE_DIR/assets/devices"
+
+# Copy daemon binary so /proc/self/exe resolves to writable directory
+if ! cmp -s "@@LIBDIR@@/wifiman-desktopd" "$WIFIMAN_STATE_DIR/wifiman-desktopd" 2>/dev/null; then
+  cp -f "@@LIBDIR@@/wifiman-desktopd" "$WIFIMAN_STATE_DIR/wifiman-desktopd"
+  chmod +x "$WIFIMAN_STATE_DIR/wifiman-desktopd"
+fi
+
+# Symlink read-only companion files (executables)
+for f in wg-quick wireguard-go wg_report.sh; do
+  if [ -e "@@LIBDIR@@/$f" ]; then
+    ln -sf "@@LIBDIR@@/$f" "$WIFIMAN_STATE_DIR/$f"
+  fi
+done
+
+# Create a wg wrapper that filters "wg show interfaces" to only return
+# wifiman-managed interfaces (wg* prefix). The daemon concatenates all
+# interfaces from this output into a single "wg show" call, which breaks
+# when non-wifiman WireGuard interfaces (e.g. wirecat-oob) are present.
+if [ ! -f "$WIFIMAN_STATE_DIR/wg" ]; then
+  cat > "$WIFIMAN_STATE_DIR/wg" << 'WGEOF'
+#!@@BASH@@
+if [ "$1" = "show" ] && [ "$2" = "interfaces" ]; then
+  "@@LIBDIR@@/wg" show interfaces | tr ' ' '\n' | grep '^wg' | tr '\n' ' '
+  echo
+else
+  exec "@@LIBDIR@@/wg" "$@"
+fi
+WGEOF
+  chmod +x "$WIFIMAN_STATE_DIR/wg"
+fi
+
+# Copy config files (need to be writable for runtime modifications)
+for f in .env .env.development .env.staging; do
+  if [ -e "@@LIBDIR@@/$f" ] && [ ! -f "$WIFIMAN_STATE_DIR/$f" ]; then
+    cp "@@LIBDIR@@/$f" "$WIFIMAN_STATE_DIR/$f"
+  fi
+done
+
+export PATH="@@DAEMONPATH@@:''${PATH:-}"
+exec "$WIFIMAN_STATE_DIR/wifiman-desktopd" "$@"
+ENDSCRIPT
+
+      substituteInPlace $out/bin/wifiman-desktopd \
+        --replace-warn "@@BASH@@" "${bash}/bin/bash" \
+        --replace-warn "@@LIBDIR@@" "$out/lib/wifiman-desktop" \
+        --replace-warn "@@DAEMONPATH@@" "${daemonPath}"
+      chmod +x $out/bin/wifiman-desktopd
+
+      # Wrap the desktop GUI binary
+      wrapProgram $out/bin/wifiman-desktop \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            desktop-file-utils
+            xdg-utils
+          ]
+        } \
+        --prefix LD_LIBRARY_PATH : ${
+          lib.makeLibraryPath [
+            libayatana-appindicator
+          ]
+        } \
+        --set GIO_EXTRA_MODULES "${glib-networking}/lib/gio/modules"
+
+      runHook postInstall
+    '';
 
   meta = with lib; {
     description = "Desktop App for UniFi Device Discovery and Teleport VPN";
