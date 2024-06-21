From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnomeExtensions.systemd-manager: allow install polkit files
Date: Fri, 21 Jun 2024 09:02:45 +0000
Message-ID: <321469.patch.4c0a299d2c68@nixpkgs.nixlore.dev>
In-Reply-To: <321469@nixpkgs.nixlore.dev>
References: <321469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321469/commits/4c0a299d2c685d9180c2928dff0bb6cb53df60fc
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/systemd-manager/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/desktops/gnome/extensions/systemd-manager/default.nix b/pkgs/desktops/gnome/extensions/systemd-manager/default.nix
index 148df22805cc..6ccfae4c9c3e 100644
--- a/pkgs/desktops/gnome/extensions/systemd-manager/default.nix
+++ b/pkgs/desktops/gnome/extensions/systemd-manager/default.nix
@@ -3,8 +3,15 @@
   stdenvNoCC,
   fetchFromGitHub,
   glib,
+  # These loosen security a bit, so we don't install them by default. See also:
+  # https://github.com/hardpixel/systemd-manager?tab=readme-ov-file#without-password-prompt
+  allowPolkitPolicy ? "none",
+  config,
+  systemd ? config.systemd.package,
 }:
 
+assert lib.elem allowPolkitPolicy [ "none" "pkexec" "systemctl" ];
+
 stdenvNoCC.mkDerivation rec {
   pname = "gnome-shell-extension-systemd-manager";
   version = "16";
@@ -26,6 +33,15 @@ stdenvNoCC.mkDerivation rec {
 
     mkdir -p $out/share/gnome-shell/extensions
     mv systemd-manager@hardpixel.eu $out/share/gnome-shell/extensions
+  '' + lib.optionalString (allowPolkitPolicy == "pkexec") ''
+    local bn=org.freedesktop.policykit.pkexec.systemctl.policy
+    mkdir -p $out/share/polkit-1/actions
+    substitute systemd-policies/$bn $out/share/polkit-1/actions/$bn \
+      --replace-fail /usr/bin/systemctl ${lib.getBin systemd}/bin/systemctl
+  '' + lib.optionalString (allowPolkitPolicy == "systemctl") ''
+    install -Dm0644 \
+      systemd-policies/10-service_status.rules \
+      $out/share/polkit-1/rules.d/10-gnome-extension-systemd-manager.rules
   '';
 
   passthru = {
