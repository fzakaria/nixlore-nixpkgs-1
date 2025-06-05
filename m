From: "Relief Melone" <relief.melone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Mailspring - added Mailspring to the module list - added a configurable module for mailspring - added relief-melone to the list of maintainers
Date: Thu, 05 Jun 2025 10:08:53 +0000
Message-ID: <414188.patch.a5079bc57619@nixpkgs.nixlore.dev>
In-Reply-To: <414188@nixpkgs.nixlore.dev>
References: <414188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414188/commits/a5079bc576194b83ca3b5654f3888d757e605aac
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |   7 ++
 nixos/modules/module-list.nix         |   1 +
 nixos/modules/programs/mailspring.nix | 114 ++++++++++++++++++++++++++
 3 files changed, 122 insertions(+)
 create mode 100644 nixos/modules/programs/mailspring.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c4e3b729bf59..70aaceda1d41 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20601,6 +20601,13 @@
     githubId = 337811;
     name = "Rehno Lindeque";
   };
+  relief-melone = {
+    email = "relief.melone@proton.me";
+    github = "relief-melone";
+    githubId = 6393439;
+    name = "Relief Melone";
+    keys = [ { fingerprint = "8FA81E61BCA8A9DAA03463AF29AF463035D86E25"; } ];
+  };
   relrod = {
     email = "ricky@elrod.me";
     github = "relrod";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7284ca5e39ac..9db8578671f5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -249,6 +249,7 @@
   ./programs/liboping.nix
   ./programs/light.nix
   ./programs/localsend.nix
+  ./programs/mailspring.nix
   ./programs/mdevctl.nix
   ./programs/mepo.nix
   ./programs/mininet.nix
diff --git a/nixos/modules/programs/mailspring.nix b/nixos/modules/programs/mailspring.nix
new file mode 100644
index 000000000000..a732d5214b5b
--- /dev/null
+++ b/nixos/modules/programs/mailspring.nix
@@ -0,0 +1,114 @@
+{
+  pkgs,
+  config,
+  lib,
+  ...
+}:
+let
+  emptySource = pkgs.runCommand "empty-source" { } ''
+    mkdir $out
+  '';
+  desktopItem = pkgs.makeDesktopItem {
+    name = "mailspring";
+    desktopName = "Mailspring";
+    genericName = "Email Client";
+    exec = "mailspring";
+    terminal = false;
+    type = "Application";
+    categories = [
+      "Network"
+      "Email"
+    ];
+    icon = "mailspring";
+  };
+
+  wrapPackage =
+    { settings }:
+    pkgs.stdenv.mkDerivation rec {
+      pname = "mailspring";
+      version = lib.getVersion pkgs.mailspring;
+      executable = pkgs.writeShellScript "mailspring.sh" ''
+        EXECUTABLE=${lib.getExe pkgs.mailspring}
+        FLAGS=${
+          lib.concatStringsSep " " (
+            [ ]
+            ++ lib.optional (settings.password-store != null) "--password-store=${settings.password-store}"
+            ++ lib.optional (settings.dev != null) "--dev=${toString settings.dev}"
+            ++ lib.optional (settings.log-file != null) "--log-file=${settings.log-file}"
+            ++ lib.optional (settings.background != null) "--background=${toString settings.background}"
+            ++ lib.optional (settings.safe != null) "--safe=${toString settings.safe}"
+          )
+        }
+
+        if [ "$#" -gt 0 ]; then
+          $EXECUTABLE "$@"
+        else
+          $EXECUTABLE $FLAGS
+        fi
+      '';
+      src = emptySource;
+      nativeBuildInputs = [ pkgs.copyDesktopItems ];
+      installPhase = ''
+        runHook preInstall
+        mkdir -p $out/bin $out/share
+        install -Dm755 ${executable} -T $out/bin/mailspring
+        cp -r ${pkgs.mailspring}/share/icons $out/share
+        cp -r ${desktopItem}/* $out/
+        runHook postInstall
+      '';
+
+      desktopItems = [ "share/applications/mailspring.desktop" ];
+    };
+in
+{
+  options.programs.mailspring = {
+    enable = lib.mkEnableOption "Mailspring E-Mail client";
+
+    settings.password-store = lib.mkOption {
+      type = lib.types.enum [
+        "basic"
+        "gnome-keyring"
+        "gnome-libsecret"
+        "kwallet"
+        "kwallet5"
+        "kwallet6"
+        "pass"
+      ];
+      description = "e.g. kwallet6 or gnome-libsecret";
+    };
+
+    settings.log-file = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = "Log all test output to file";
+    };
+
+    settings.dev = lib.mkOption {
+      type = lib.types.nullOr lib.types.bool;
+      default = null;
+      description = "Run in development mode";
+    };
+
+    settings.background = lib.mkOption {
+      type = lib.types.nullOr lib.types.bool;
+      default = null;
+      description = "Start Mailspring in the background";
+    };
+
+    settings.safe = lib.mkOption {
+      type = lib.types.nullOr lib.types.bool;
+      default = null;
+      description = "Do not load packages from the settings 'packages' or 'dev/packages' folders.";
+    };
+  };
+
+  config = lib.mkIf config.programs.mailspring.enable {
+    environment.systemPackages = with config.programs.mailspring; [
+      (wrapPackage { inherit settings; })
+    ];
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    relief-melone
+  ];
+}
