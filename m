From: "outfoxxed" <outfoxxed@outfoxxed.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/acpid: minor refactoring
Date: Sun, 31 Dec 2023 11:44:31 +0000
Message-ID: <277898.patch.91654aa90672@nixpkgs.nixlore.dev>
In-Reply-To: <277898@nixpkgs.nixlore.dev>
References: <277898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277898/commits/91654aa906727b647903535a33add492606084c4
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/acpid.nix | 13 +++++++------
 pkgs/os-specific/linux/acpid/default.nix  |  1 +
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
index f288ac30ce1c..ad7b5f285e4f 100644
--- a/nixos/modules/services/hardware/acpid.nix
+++ b/nixos/modules/services/hardware/acpid.nix
@@ -14,12 +14,13 @@ let
     '';
 
     mkHandler = name: handler: ''
-      echo "event=${handler.event}" > "$out/handlers/${name}"
-      echo "action=$out/scripts/${name}.sh" >> "$out/handlers/${name}"
+      {
+        echo "event=${handler.event}"
+        echo "action=$out/scripts/${name}.sh"
+      } > "$out/handlers/${name}"
     '';
-  in pkgs.runCommand "acpi-events" { preferLocalBuild = true; } ''
-    mkdir -p $out/scripts
-    mkdir -p $out/handlers
+  in pkgs.runCommandLocal "acpi-events" {} ''
+    mkdir -p $out/scripts $out/handlers
     ${concatStringsSep "\n" (mapAttrsToList mkScript handlers)}
     ${concatStringsSep "\n" (mapAttrsToList mkHandler handlers)}
   '';
@@ -139,7 +140,7 @@ let
       script = ''
         ln -s /run /var/run || true
 
-        ${cfg.package}/bin/acpid \
+        ${lib.getExe cfg.package} \
           --foreground \
           --netlink \
           --confdir "${acpiConfFor cfg}/handlers" \
diff --git a/pkgs/os-specific/linux/acpid/default.nix b/pkgs/os-specific/linux/acpid/default.nix
index 8f981ec401bc..81f74ac060ba 100644
--- a/pkgs/os-specific/linux/acpid/default.nix
+++ b/pkgs/os-specific/linux/acpid/default.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://sourceforge.net/projects/acpid2/";
     description = "A daemon for delivering ACPI events to userspace programs";
+    mainProgram = "acpid";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
   };
