From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-install-tools: enable flakes when using nixos-generate-config --flake
Date: Thu, 06 Mar 2025 13:42:40 +0000
Message-ID: <387594.patch.b32b014fd920@nixpkgs.nixlore.dev>
In-Reply-To: <387594@nixpkgs.nixlore.dev>
References: <387594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387594/commits/b32b014fd920b35998e079a89f7871842ff84198
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-generate-config.pl |  6 ++++++
 nixos/modules/installer/tools/tools.nix                |  1 +
 nixos/tests/nixos-generate-config.nix                  | 10 ++++++++++
 3 files changed, 17 insertions(+)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 1038fadec37d..f089e3146ba3 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -685,8 +685,14 @@ if ($showHardwareConfig) {
     mkpath($outDir, 0, 0755);
     write_file($fn, $hwConfig);
 
+    my $nixConfig = "";
     $fn = "$outDir/flake.nix";
     if ($flake) {
+        $nixConfig = <<EOF;
+  # Enable flakes to allow rebuilding the system.
+  nix.settings.experimental-features = [ "flakes" "nix-command" ];
+
+EOF
         if ($force || ! -e $fn) {
             print STDERR "writing $fn...\n";
             mkpath($outDir, 0, 0755);
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index b45c51e98192..54ae65600e07 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -106,6 +106,7 @@ let
           ./hardware-configuration.nix
         ];
 
+    $nixConfig
     $bootLoaderConfig
       # networking.hostName = "nixos"; # Define your hostname.
       # Pick only one of the below networking options.
diff --git a/nixos/tests/nixos-generate-config.nix b/nixos/tests/nixos-generate-config.nix
index 175849bcac62..ea185af6fe66 100644
--- a/nixos/tests/nixos-generate-config.nix
+++ b/nixos/tests/nixos-generate-config.nix
@@ -43,10 +43,20 @@
         "grep 'services\\.desktopManager\\.gnome\\.enable = true;' /etc/nixos/configuration.nix"
     )
 
+      # Ensure flakes are not enabled by default.
+      machine.fail(
+          "grep -F 'nix.settings.experimental-features = [ \"flakes\" \"nix-command\" ];' /etc/nixos/configuration.nix"
+      )
+
     machine.succeed("rm -rf /etc/nixos")
     machine.succeed("nixos-generate-config --flake")
     machine.succeed("nix-instantiate --parse /etc/nixos/flake.nix /etc/nixos/configuration.nix /etc/nixos/hardware-configuration.nix")
 
+      # Ensure flakes are enabled when `--flake` was passed.
+      machine.succeed(
+          "grep -F 'nix.settings.experimental-features = [ \"flakes\" \"nix-command\" ];' /etc/nixos/configuration.nix"
+      )
+
     machine.succeed("mv /etc/nixos /etc/nixos-with-flake-arg")
     machine.succeed("printf '[Defaults]\nFlake = 1\n' > /etc/nixos-generate-config.conf")
     machine.succeed("nixos-generate-config")
