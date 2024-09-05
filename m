From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installation-device: modularize getty.helpLine in blocks & make them optional
Date: Thu, 05 Sep 2024 15:16:03 +0000
Message-ID: <339826.patch.ead86b7ea833@nixpkgs.nixlore.dev>
In-Reply-To: <339826@nixpkgs.nixlore.dev>
References: <339826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339826/commits/ead86b7ea83313245198640fab03acbadd6e5367
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/profiles/installation-device.nix  | 39 ++++++++++++-------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index 7e22d4b6b684..1c574d7256f6 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -52,21 +52,30 @@ with lib;
     services.getty.autologinUser = "nixos";
 
     # Some more help text.
-    services.getty.helpLine = ''
-      The "nixos" and "root" accounts have empty passwords.
-
-      To log in over ssh you must set a password for either "nixos" or "root"
-      with `passwd` (prefix with `sudo` for "root"), or add your public key to
-      /home/nixos/.ssh/authorized_keys or /root/.ssh/authorized_keys.
-
-      If you need a wireless connection, type
-      `sudo systemctl start wpa_supplicant` and configure a
-      network using `wpa_cli`. See the NixOS manual for details.
-    '' + optionalString config.services.xserver.enable ''
-
-      Type `sudo systemctl start display-manager' to
-      start the graphical user interface.
-    '';
+    services.getty.helpLine =
+      let
+        concatBlocks = blocks: concatStringsSep "\n" (filter (x: x != "") blocks);
+      in
+      concatBlocks [
+        # each block must have a trailing newline
+        ''
+          The "nixos" and "root" accounts have empty passwords.
+        ''
+        (optionalString config.services.openssh.enable ''
+          To log in over ssh you must set a password for either "nixos" or "root"
+          with `passwd` (prefix with `sudo` for "root"), or add your public key to
+          /home/nixos/.ssh/authorized_keys or /root/.ssh/authorized_keys.
+        '')
+        (optionalString config.networking.wireless.enable ''
+          If you need a wireless connection, type
+          `sudo systemctl start wpa_supplicant` and configure a
+          network using `wpa_cli`. See the NixOS manual for details.
+        '')
+        (optionalString config.services.xserver.enable ''
+          Type `sudo systemctl start display-manager' to
+          start the graphical user interface.
+        '')
+      ];
 
     # We run sshd by default. Login is only possible after adding a
     # password via "passwd" or by adding a ssh key to ~/.ssh/authorized_keys.
