From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpanel: init at 0-unstable-2025-06-20
Date: Thu, 01 May 2025 13:14:50 +0000
Message-ID: <379994.r2809768059@nixpkgs.nixlore.dev>
In-Reply-To: <379994@nixpkgs.nixlore.dev>
References: <379994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379994#pullrequestreview-2809768059
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with (in order to also include tray functionality, testing your other pr in the process)
```ShellSession
$ gh pr checkout 379994
$ git fetch upstream pull/374302/merge:hyprpanel-tray
$ git merge hyprpanel-tray
$ git apply <<< EOF
diff --git i/pkgs/by-name/hy/hyprpanel/package.nix w/pkgs/by-name/hy/hyprpanel/package.nix
index f241e248895b..ab90afc12289 100644
--- i/pkgs/by-name/hy/hyprpanel/package.nix
+++ w/pkgs/by-name/hy/hyprpanel/package.nix
@@ -45,11 +45,6 @@ ags.bundle {
     hash = "sha256-yuIb6/gGcII+2YgtTLcYdga0pcL63B18xQ/oitOhg7k=";
   };

-  patches = [
-    # please merge https://github.com/NixOS/nixpkgs/pull/374302
-    ./remove-tray.patch
-  ];
-
   # keep in sync with https://github.com/Jas-SinghFSU/HyprPanel/blob/master/flake.nix#L28
   dependencies = [
     astal.apps
@@ -62,7 +57,7 @@ ags.bundle {
     astal.notifd
     astal.powerprofiles
     # https://github.com/NixOS/nixpkgs/pull/374302
-    # astal.tray
+    astal.tray
     astal.wireplumber

     bluez
EOF
```
Nixos 25.05, Nvidia GTX 1050 Ti, Hyprland 0.48.1, uwsm 0.21.3.

Works :+1:, all functionality seems to be working including sidebar OSD and settings menu (only thing I can't test easily is battery tray but it seems to be at least picking up something from the acpi). Patch looks good, one nit.

Reviewed-by: dtomvan <dtomvan@users.noreply.github.com>
