From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: make gdm-password pam config in line with upstream
Date: Mon, 29 Jul 2024 13:52:30 +0000
Message-ID: <330721.c2256009325@nixpkgs.nixlore.dev>
In-Reply-To: <330721@nixpkgs.nixlore.dev>
References: <330721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330721#issuecomment-2256009325
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this with my configuration and it seems fine. CC @jtojnar
```patch

diff --git a/system/services/gnome-keyring.nix b/system/services/gnome-keyring.nix
index 5b75ac4..35460c4 100644
--- a/system/services/gnome-keyring.nix
+++ b/system/services/gnome-keyring.nix
@@ -1,8 +1,29 @@
 # GNOME Keyring for storing/encrypting sycrets
 # apps like vscode stores encrypted data using it
-{...}: {
+{config, lib, pkgs, ...}:
+let
+  pamCfg = config.security.pam.services;
+in {
   services.gnome.gnome-keyring.enable = true;
   security.pam.services.login.enableGnomeKeyring = true; # load gnome-keyring at startup
+
+  security.pam.services.gdm-password.text = lib.mkForce ''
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
+      '';
   programs.seahorse.enable = true; # enable the graphical frontend for managing
   # NOTE: GNOME keyring does not enable a ssh agent/GPG agent in NixOS
 }

```
