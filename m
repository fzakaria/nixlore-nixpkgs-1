From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gdm: make gdm-password pam config in line with upstream
Date: Sun, 28 Jul 2024 19:45:13 +0000
Message-ID: <330721.patch.b0c96d2d1f77@nixpkgs.nixlore.dev>
In-Reply-To: <330721@nixpkgs.nixlore.dev>
References: <330721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330721/commits/b0c96d2d1f7715e62d875c8533b850e8808035ad
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adapted from https://gitlab.gnome.org/GNOME/gdm/-/blob/81ee658c11381912131dd4a29e84190f7f9cd039/data/pam-arch/gdm-password.pam
---
 .../services/x11/display-managers/gdm.nix     | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index 6a915a3f2f09..26cae2e12095 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -302,10 +302,21 @@ in
       '';
 
       gdm-password.text = ''
-        auth      substack      login
-        account   include       login
-        password  substack      login
-        session   include       login
+        auth       include       login
+        ${lib.optionalString pamCfg.login.enableGnomeKeyring ''
+          auth       optional      ${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so
+        ''}
+
+        account    include       login
+        password   include       login
+        ${lib.optionalString pamCfg.login.enableGnomeKeyring ''
+          password   optional      ${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so use_authtok
+        ''}
+
+        session    include       login
+        ${lib.optionalString pamCfg.login.enableGnomeKeyring ''
+          session    optional      ${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so auto_start
+        ''}
       '';
 
       gdm-autologin.text = ''
