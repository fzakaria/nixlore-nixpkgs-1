From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnomeExtensions.systemd-manager: nixfmt & add doronbehar as maintainer
Date: Fri, 21 Jun 2024 09:02:46 +0000
Message-ID: <321469.patch.679224d7c76a@nixpkgs.nixlore.dev>
In-Reply-To: <321469@nixpkgs.nixlore.dev>
References: <321469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321469/commits/679224d7c76a17da4ac5e5d6170f8e3023217fea
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/systemd-manager/default.nix    | 46 +++++++++++--------
 1 file changed, 28 insertions(+), 18 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/systemd-manager/default.nix b/pkgs/desktops/gnome/extensions/systemd-manager/default.nix
index 6ccfae4c9c3e..0b8e52af802b 100644
--- a/pkgs/desktops/gnome/extensions/systemd-manager/default.nix
+++ b/pkgs/desktops/gnome/extensions/systemd-manager/default.nix
@@ -10,7 +10,11 @@
   systemd ? config.systemd.package,
 }:
 
-assert lib.elem allowPolkitPolicy [ "none" "pkexec" "systemctl" ];
+assert lib.elem allowPolkitPolicy [
+  "none"
+  "pkexec"
+  "systemctl"
+];
 
 stdenvNoCC.mkDerivation rec {
   pname = "gnome-shell-extension-systemd-manager";
@@ -27,22 +31,25 @@ stdenvNoCC.mkDerivation rec {
 
   nativeBuildInputs = [ glib ];
 
-  postInstall = ''
-    rm systemd-manager@hardpixel.eu/schemas/gschemas.compiled
-    glib-compile-schemas systemd-manager@hardpixel.eu/schemas
-
-    mkdir -p $out/share/gnome-shell/extensions
-    mv systemd-manager@hardpixel.eu $out/share/gnome-shell/extensions
-  '' + lib.optionalString (allowPolkitPolicy == "pkexec") ''
-    local bn=org.freedesktop.policykit.pkexec.systemctl.policy
-    mkdir -p $out/share/polkit-1/actions
-    substitute systemd-policies/$bn $out/share/polkit-1/actions/$bn \
-      --replace-fail /usr/bin/systemctl ${lib.getBin systemd}/bin/systemctl
-  '' + lib.optionalString (allowPolkitPolicy == "systemctl") ''
-    install -Dm0644 \
-      systemd-policies/10-service_status.rules \
-      $out/share/polkit-1/rules.d/10-gnome-extension-systemd-manager.rules
-  '';
+  postInstall =
+    ''
+      rm systemd-manager@hardpixel.eu/schemas/gschemas.compiled
+      glib-compile-schemas systemd-manager@hardpixel.eu/schemas
+
+      mkdir -p $out/share/gnome-shell/extensions
+      mv systemd-manager@hardpixel.eu $out/share/gnome-shell/extensions
+    ''
+    + lib.optionalString (allowPolkitPolicy == "pkexec") ''
+      local bn=org.freedesktop.policykit.pkexec.systemctl.policy
+      mkdir -p $out/share/polkit-1/actions
+      substitute systemd-policies/$bn $out/share/polkit-1/actions/$bn \
+        --replace-fail /usr/bin/systemctl ${lib.getBin systemd}/bin/systemctl
+    ''
+    + lib.optionalString (allowPolkitPolicy == "systemctl") ''
+      install -Dm0644 \
+        systemd-policies/10-service_status.rules \
+        $out/share/polkit-1/rules.d/10-gnome-extension-systemd-manager.rules
+    '';
 
   passthru = {
     extensionUuid = "systemd-manager@hardpixel.eu";
@@ -53,6 +60,9 @@ stdenvNoCC.mkDerivation rec {
     description = "GNOME Shell extension to manage systemd services";
     homepage = "https://github.com/hardpixel/systemd-manager";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ linsui ];
+    maintainers = with maintainers; [
+      linsui
+      doronbehar
+    ];
   };
 }
