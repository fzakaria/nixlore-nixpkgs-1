From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] slack: autoformat
Date: Wed, 07 May 2025 12:36:42 +0000
Message-ID: <404906.patch.b205906bd461@nixpkgs.nixlore.dev>
In-Reply-To: <404906@nixpkgs.nixlore.dev>
References: <404906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404906/commits/b205906bd461e73c93c557f37d8fd51c76f379af
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slack/package.nix | 77 +++++++++++++++----------------
 1 file changed, 38 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/sl/slack/package.nix b/pkgs/by-name/sl/slack/package.nix
index f35536abf26f..43c44d7bcd97 100644
--- a/pkgs/by-name/sl/slack/package.nix
+++ b/pkgs/by-name/sl/slack/package.nix
@@ -172,45 +172,44 @@ let
     dontBuild = true;
     dontPatchELF = true;
 
-    installPhase =
-      ''
-        runHook preInstall
-
-        # The deb file contains a setuid binary, so 'dpkg -x' doesn't work here
-        dpkg --fsys-tarfile $src | tar --extract
-        rm -rf usr/share/lintian
-
-        mkdir -p $out
-        mv usr/* $out
-
-        # Otherwise it looks "suspicious"
-        chmod -R g-w $out
-
-        for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* \) ); do
-          patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true
-          patchelf --set-rpath ${rpath}:$out/lib/slack $file || true
-        done
-
-        # Replace the broken bin/slack symlink with a startup wrapper.
-        # Make xdg-open overrideable at runtime.
-        rm $out/bin/slack
-        makeWrapper $out/lib/slack/slack $out/bin/slack \
-          --prefix XDG_DATA_DIRS : $GSETTINGS_SCHEMAS_PATH \
-          --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
-          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer --enable-wayland-ime=true}}"
-
-        # Fix the desktop link
-        substituteInPlace $out/share/applications/slack.desktop \
-          --replace-fail /usr/bin/ $out/bin/ \
-          --replace-fail /usr/share/pixmaps/slack.png slack \
-          --replace-fail bin/slack "bin/slack -s"
-
-        # Prevent Un-blacklist pipewire integration to enable screen sharing on wayland.
-        # https://github.com/flathub/com.slack.Slack/issues/101#issuecomment-1807073763
-        sed -i -e 's/,"WebRTCPipeWireCapturer"/,"LebRTCPipeWireCapturer"/' $out/lib/slack/resources/app.asar
-
-        runHook postInstall
-      '';
+    installPhase = ''
+      runHook preInstall
+
+      # The deb file contains a setuid binary, so 'dpkg -x' doesn't work here
+      dpkg --fsys-tarfile $src | tar --extract
+      rm -rf usr/share/lintian
+
+      mkdir -p $out
+      mv usr/* $out
+
+      # Otherwise it looks "suspicious"
+      chmod -R g-w $out
+
+      for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* \) ); do
+        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true
+        patchelf --set-rpath ${rpath}:$out/lib/slack $file || true
+      done
+
+      # Replace the broken bin/slack symlink with a startup wrapper.
+      # Make xdg-open overrideable at runtime.
+      rm $out/bin/slack
+      makeWrapper $out/lib/slack/slack $out/bin/slack \
+        --prefix XDG_DATA_DIRS : $GSETTINGS_SCHEMAS_PATH \
+        --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer --enable-wayland-ime=true}}"
+
+      # Fix the desktop link
+      substituteInPlace $out/share/applications/slack.desktop \
+        --replace-fail /usr/bin/ $out/bin/ \
+        --replace-fail /usr/share/pixmaps/slack.png slack \
+        --replace-fail bin/slack "bin/slack -s"
+
+      # Prevent Un-blacklist pipewire integration to enable screen sharing on wayland.
+      # https://github.com/flathub/com.slack.Slack/issues/101#issuecomment-1807073763
+      sed -i -e 's/,"WebRTCPipeWireCapturer"/,"LebRTCPipeWireCapturer"/' $out/lib/slack/resources/app.asar
+
+      runHook postInstall
+    '';
   };
 
   darwin = stdenv.mkDerivation {
