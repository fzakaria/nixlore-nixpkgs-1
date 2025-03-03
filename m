From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-manager: add StartupWMClass= to desktop file
Date: Mon, 03 Mar 2025 16:23:12 +0000
Message-ID: <386775.patch.733d67787534@nixpkgs.nixlore.dev>
In-Reply-To: <386775@nixpkgs.nixlore.dev>
References: <386775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386775/commits/733d67787534fe13b6b5f4592fb12bbf6ce14e02
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix icon (and app name) in GNOME dash/dock and when alt-tabbing.

Before: generic exe icon and app name ".virt-manager-wrapped"
After: virt-manager icon and app name "Virtual Machine Manager"
---
 .../virtualization/virt-manager/default.nix            | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
index 59f64cc47c10..593cd4d63c78 100644
--- a/pkgs/applications/virtualization/virt-manager/default.nix
+++ b/pkgs/applications/virtualization/virt-manager/default.nix
@@ -75,6 +75,16 @@ stdenv.mkDerivation rec {
       gst_all_1.gst-plugins-good
       spice-gtk
     ];
+
+  postInstall = ''
+    if ! grep -q StartupWMClass= "$out/share/applications/virt-manager.desktop"; then
+        echo "StartupWMClass=.virt-manager-wrapped" >> "$out/share/applications/virt-manager.desktop"
+    else
+        echo "error: upstream desktop file already contains StartupWMClass=, please update Nix expr" >&2
+        exit 1
+    fi
+  '';
+
   preFixup = ''
     glib-compile-schemas $out/share/gsettings-schemas/${pname}-${version}/glib-2.0/schemas
 
