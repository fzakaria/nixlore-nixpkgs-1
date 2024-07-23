From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Tue, 23 Jul 2024 10:53:17 +0000
Message-ID: <310474.c2244890409@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2244890409
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I got a working copy with the diff below.

Please also:

1. Format the files with `nixfmt-rfc-style`
2. Use one commit for the package and one for the module
3. Add a comment why `bubblewrap` is necessary (something like "hardcoded paths to file directory structure")
4. Move the wrap script to a `let ... in` construct.

My changes do the following:
- add a fixed user/group because `ToDesk` service _and_  the `ToDesk` app _both_  need read/write access to the config file
- move files to `$out/bin` instead of `opt`
- add basic `systemd` protection (should be the same as `DynamicUser`)
- remove creation of `/var/lib/todesk` in the package. Systemd will take care of that


When the changes are added and you tried out the changes, please ping me again.

Diff:
```patch
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index f26917c0bad5..1c4e8d6ca6c5 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -356,6 +356,7 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
+      todesk = 327;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -666,6 +667,7 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
+      todesk = 327;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/services/monitoring/todesk.nix b/nixos/modules/services/monitoring/todesk.nix
index 4bdea5a196db..894bda890bbb 100644
--- a/nixos/modules/services/monitoring/todesk.nix
+++ b/nixos/modules/services/monitoring/todesk.nix
@@ -14,6 +14,23 @@ in
     services.todesk.enable = lib.mkEnableOption "ToDesk daemon";
     services.todesk.package = lib.mkPackageOption pkgs "todesk" { };
 
+    services.todesk = {
+      user = lib.mkOption {
+      type = lib.types.str;
+      default = "todesk";
+      description = ''
+        ToDesk User.
+      '';
+      };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "todesk";
+      description = ''
+        ToDesk group. Users who want to use `todesk` need to be part of this group.
+      '';
+      };
+    };
   };
 
   ###### implementation
@@ -22,18 +39,37 @@ in
 
     environment.systemPackages = [ cfg.package ];
 
+    users.users.${cfg.user} = {
+      description = "ToDesk user";
+      uid = config.ids.uids.todesk;
+      group = cfg.group;
+    };
+
+    users.groups.${cfg.group} = {
+      gid = config.ids.gids.todesk;
+    };
+
     systemd.services.todeskd = {
       description = "ToDesk Daemon Service";
 
       wantedBy = [ "multi-user.target" ];
       wants = [ "network-online.target" "nss-lookup.target" ];
       serviceConfig = {
-        Type = "simple";
-        Environment = "LIBVA_DRIVER_NAME=iHD LIBVA_DRIVERS_PATH=${cfg.package}/opt/todesk/bin";
-        ExecStart = "${cfg.package}/opt/todesk/bin/ToDeskService-Wrap";
+        Environment = "LIBVA_DRIVER_NAME=iHD LIBVA_DRIVERS_PATH=${cfg.package}/bin";
+        ExecStart = "${cfg.package}/bin/ToDeskService-Wrap";
         ExecReload = "${pkgs.coreutils}/bin/kill -SIGINT $MAINPID";
         Restart = "on-failure";
-        User = "root";
+        # we need a fixed group/user so the user running
+        # `ToDesk-Wrap` can modify the config in /var/lib/todesk
+        User = "todesk";
+        Group = "todesk";
+        WorkingDirectory = "/var/lib/todesk";
+        StateDirectory = "todesk";
+        StateDirectoryMode = "0770";
+        ProtectSystem="strict";
+        ProtectHome="read-only";
+        PrivateTmp="yes";
+        RemoveIPC="yes";
       };
     };
   };
diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index 27e3c4f2276f..dd0c34f9accd 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -78,11 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
         runHook preInstall
         mkdir "$out"
         cp -r todesk-src/* "$out"
-        echo "#! ${bash}/bin/bash -e" > "$out/opt/todesk/bin/ToDesk-Wrap"
-        echo "if [ ! -d /var/lib/todesk ]; then">> "$out/opt/todesk/bin/ToDesk-Wrap"
-        echo "mkdir /var/lib/todesk" >> "$out/opt/todesk/bin/ToDesk-Wrap"
-        echo "fi">> "$out/opt/todesk/bin/ToDesk-Wrap"
-        echo "${bubblewrap}/bin/bwrap --dev /dev --ro-bind /nix/store /nix/store --bind $out/opt/todesk/bin /opt/todesk/bin --ro-bind $out/opt/todesk/res /opt/todesk/res --bind /var/lib/todesk /opt/todesk/config \
+        mv $out/opt/todesk/bin $out/bin
+        echo "#! ${bash}/bin/bash -e" > "$out/bin/ToDesk-Wrap"
+        echo "${bubblewrap}/bin/bwrap --dev /dev --ro-bind /nix/store /nix/store --bind $out/bin /opt/todesk/bin --ro-bind $out/opt/todesk/res /opt/todesk/res --bind /var/lib/todesk /opt/todesk/config \
                     --dev-bind /dev/dri /dev/dri \
                     --dev-bind /dev/shm /dev/shm \
                     --tmpfs /sys --tmpfs /tmp\
@@ -98,13 +96,10 @@ stdenv.mkDerivation (finalAttrs: {
                     --symlink usr/lib64 /lib64 \
                     --symlink usr/bin /bin \
                     --symlink usr/bin /sbin \
-                    --ro-bind-try \$XAUTHORITY \$XAUTHORITY /opt/todesk/bin/ToDesk  ">> "$out/opt/todesk/bin/ToDesk-Wrap"
-        chmod +x "$out/opt/todesk/bin/ToDesk-Wrap"
-        echo "#! ${bash}/bin/bash -e" > "$out/opt/todesk/bin/ToDeskService-Wrap"
-        echo "if [ ! -d /var/lib/todesk ]; then">> "$out/opt/todesk/bin/ToDeskService-Wrap"
-        echo "mkdir /var/lib/todesk && chmod 777 /var/lib/todesk" >> "$out/opt/todesk/bin/ToDeskService-Wrap"
-        echo "fi">> "$out/opt/todesk/bin/ToDeskService-Wrap"
-        echo "${bubblewrap}/bin/bwrap --dev /dev --ro-bind /nix/store /nix/store --bind $out/opt/todesk/bin /opt/todesk/bin --ro-bind $out/opt/todesk/res /opt/todesk/res --bind /var/lib/todesk /opt/todesk/config \
+                    --ro-bind-try \$XAUTHORITY \$XAUTHORITY /opt/todesk/bin/ToDesk  ">> "$out/bin/ToDesk-Wrap"
+        chmod +x "$out/bin/ToDesk-Wrap"
+        echo "#! ${bash}/bin/bash -e" > "$out/bin/ToDeskService-Wrap"
+        echo "${bubblewrap}/bin/bwrap --dev /dev --ro-bind /nix/store /nix/store --bind $out/bin /opt/todesk/bin --ro-bind $out/opt/todesk/res /opt/todesk/res --bind /var/lib/todesk /opt/todesk/config \
                     --dev-bind /dev/dri /dev/dri \
                     --dev-bind /dev/shm /dev/shm \
                     --tmpfs /sys --tmpfs /tmp\
@@ -120,17 +115,17 @@ stdenv.mkDerivation (finalAttrs: {
                     --symlink usr/lib64 /lib64 \
                     --symlink usr/bin /bin \
                     --symlink usr/bin /sbin \
-                    /opt/todesk/bin/ToDesk_Service  ">> "$out/opt/todesk/bin/ToDeskService-Wrap"
+                    /opt/todesk/bin/ToDesk_Service  ">> "$out/bin/ToDeskService-Wrap"
 
-        chmod +x "$out/opt/todesk/bin/ToDeskService-Wrap"
-        mkdir "$out/share/applications"
+        chmod +x "$out/bin/ToDeskService-Wrap"
+        mkdir -p "$out/share/applications"
         mkdir "$out/share/icons"
         mv $out/usr/share/applications/todesk.desktop $out/share/applications
         cp -rf $out/usr/share/icons/* $out/share/icons
         substituteInPlace "$out/share/applications/todesk.desktop" \
-          --replace-fail '/opt/todesk' "$out/opt/todesk"
+          --replace-fail '/opt/todesk' "$out"
         substituteInPlace "$out/share/applications/todesk.desktop" \
-          --replace-fail "$out/opt/todesk/bin/ToDesk" "$out/opt/todesk/bin/ToDesk-Wrap"
+          --replace-fail "$out/bin/ToDesk" "$out/bin/ToDesk-Wrap"
         runHook postInstall
   '';
 
@@ -143,4 +138,4 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
     mainProgram = "ToDesk-Wrap";
   };
-})
\ No newline at end of file
+})
```
