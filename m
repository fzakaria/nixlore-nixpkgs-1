From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] nixos/tools: add byAttr templates
Date: Tue, 16 Jul 2024 20:50:18 +0000
Message-ID: <327740.patch.ec8060073a85@nixpkgs.nixlore.dev>
In-Reply-To: <327740@nixpkgs.nixlore.dev>
References: <327740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327740/commits/ec8060073a8523de3cc85d04e25705a8d6b89af1
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/config-templates/by-attr.alias      |  1 +
 .../by-attribute-stable/default.nix           | 25 ++++++++++++++++++
 .../by-attribute-this-nixpkgs/default.nix     | 16 ++++++++++++
 .../by-attribute-unstable/default.nix         | 25 ++++++++++++++++++
 .../by-attribute-with-channels/default.nix    |  9 +++++++
 .../tools/config-templates/by-attribute.alias |  1 +
 .../installer/tools/nixos-generate-config.pl  | 26 +++++++++++++++++++
 nixos/modules/installer/tools/tools.nix       |  4 +++
 8 files changed, 107 insertions(+)
 create mode 100644 nixos/modules/installer/tools/config-templates/by-attr.alias
 create mode 100644 nixos/modules/installer/tools/config-templates/by-attribute-stable/default.nix
 create mode 100644 nixos/modules/installer/tools/config-templates/by-attribute-this-nixpkgs/default.nix
 create mode 100644 nixos/modules/installer/tools/config-templates/by-attribute-unstable/default.nix
 create mode 100644 nixos/modules/installer/tools/config-templates/by-attribute-with-channels/default.nix
 create mode 100644 nixos/modules/installer/tools/config-templates/by-attribute.alias

diff --git a/nixos/modules/installer/tools/config-templates/by-attr.alias b/nixos/modules/installer/tools/config-templates/by-attr.alias
new file mode 100644
index 000000000000..856a40326036
--- /dev/null
+++ b/nixos/modules/installer/tools/config-templates/by-attr.alias
@@ -0,0 +1 @@
+by-attribute
diff --git a/nixos/modules/installer/tools/config-templates/by-attribute-stable/default.nix b/nixos/modules/installer/tools/config-templates/by-attribute-stable/default.nix
new file mode 100644
index 000000000000..be73ef66f38d
--- /dev/null
+++ b/nixos/modules/installer/tools/config-templates/by-attribute-stable/default.nix
@@ -0,0 +1,25 @@
+# Don't forget to use --file argument to specify to use this file
+let
+  version = "nixos-@stableVersion@";
+  nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/${version}.tar.gz";
+  nixosSystem = import "${nixpkgs}/nixos/lib/eval-config.nix";
+  lib = import "${nixpkgs}/lib";
+in
+nixosSystem {
+  modules = [
+    ./configuration.nix
+    {
+      nix = {
+        channel.enable = false;
+        settings.nix-path = "nixpkgs=${nixpkgs}";
+      };
+    }
+  ];
+  # Provide useful values for `lib.trivial.version`.
+  lib = lib.extend (import "${nixpkgs}/lib/version-info-fixup.nix" {
+    versionSuffix = lib:
+      # check if version is commit hash
+      if lib.isList (lib.match "^[0-9A-Fa-f]{40}$" version) then ".git.${lib.substring 0 8 version}"
+      else ".git.${version}";
+  });
+}
diff --git a/nixos/modules/installer/tools/config-templates/by-attribute-this-nixpkgs/default.nix b/nixos/modules/installer/tools/config-templates/by-attribute-this-nixpkgs/default.nix
new file mode 100644
index 000000000000..9c96300f8bcb
--- /dev/null
+++ b/nixos/modules/installer/tools/config-templates/by-attribute-this-nixpkgs/default.nix
@@ -0,0 +1,16 @@
+# Don't forget to use --file argument to specify to use this file
+let
+  nixpkgs = "@thisNixpkgs@";
+  nixosSystem = import "${nixpkgs}/nixos/lib/eval-config.nix";
+in
+nixosSystem {
+  modules = [
+    ./configuration.nix
+    {
+      nix = {
+        channel.enable = false;
+        settings.nix-path = "nixpkgs=${nixpkgs}";
+      };
+    }
+  ];
+}
diff --git a/nixos/modules/installer/tools/config-templates/by-attribute-unstable/default.nix b/nixos/modules/installer/tools/config-templates/by-attribute-unstable/default.nix
new file mode 100644
index 000000000000..b1702c2c721f
--- /dev/null
+++ b/nixos/modules/installer/tools/config-templates/by-attribute-unstable/default.nix
@@ -0,0 +1,25 @@
+# Don't forget to use --file argument to specify to use this file
+let
+  version = "nixos-unstable";
+  nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/${version}.tar.gz";
+  nixosSystem = import "${nixpkgs}/nixos/lib/eval-config.nix";
+  lib = import "${nixpkgs}/lib";
+in
+nixosSystem {
+  modules = [
+    ./configuration.nix
+    {
+      nix = {
+        channel.enable = false;
+        settings.nix-path = "nixpkgs=${nixpkgs}";
+      };
+    }
+  ];
+  # Provide useful values for `lib.trivial.version`.
+  lib = lib.extend (import "${nixpkgs}/lib/version-info-fixup.nix" {
+    versionSuffix = lib:
+      # check if version is commit hash
+      if lib.isList (lib.match "^[0-9A-Fa-f]{40}$" version) then ".git.${lib.substring 0 8 version}"
+      else ".git.${version}";
+  });
+}
diff --git a/nixos/modules/installer/tools/config-templates/by-attribute-with-channels/default.nix b/nixos/modules/installer/tools/config-templates/by-attribute-with-channels/default.nix
new file mode 100644
index 000000000000..dcbf4f1420ba
--- /dev/null
+++ b/nixos/modules/installer/tools/config-templates/by-attribute-with-channels/default.nix
@@ -0,0 +1,9 @@
+# Don't forget to use --file argument to specify to use this file
+let
+  nixosSystem = import <nixpkgs/nixos/lib/eval-config.nix>;
+in
+nixosSystem {
+  modules = [
+    ./configuration.nix
+  ];
+}
diff --git a/nixos/modules/installer/tools/config-templates/by-attribute.alias b/nixos/modules/installer/tools/config-templates/by-attribute.alias
new file mode 100644
index 000000000000..996886558413
--- /dev/null
+++ b/nixos/modules/installer/tools/config-templates/by-attribute.alias
@@ -0,0 +1 @@
+by-attribute-with-channels
diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index e9252d726433..987e6bf1ea5e 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -97,6 +97,17 @@ if (-d "@templateDir@/$configTemplate") {
 }
 
 
+sub fetchRevision {
+    my $channel = shift;
+    my $response = `@curl@ -sfL https://nixos.org/channels/$channel/git-revision`;
+    if ($? != 0) {
+        print STDERR "warning: failed to fetch $channel git revision\n";
+        return "$channel";
+    }
+    return $response;
+}
+
+
 my @attrs = ();
 my @kernelModules = ();
 my @initrdKernelModules = ();
@@ -731,6 +742,8 @@ EOF
 @configuration@
 EOF
         # Apply template
+        my $unstableRevision = "";
+        my $stableRevision = "";
 
         if ($templateDir ne "") {
             my $templateFiles = `find $templateDir -type f`;
@@ -745,6 +758,19 @@ EOF
                 my $targetDir = dirname($targetPath);
 
                 my $templateContent = read_file($templateFile);
+                if ($unstableRevision eq "" && $templateContent =~ /  version = "nixos-unstable"/) {
+                    $unstableRevision = fetchRevision("nixos-unstable");
+                }
+                if ($templateContent =~ /  version = "nixos-unstable"/ && $unstableRevision ne "" ) {
+                    $templateContent =~ s/  version = "nixos-unstable"/  version = "$unstableRevision"/;
+                }
+                if ($stableRevision eq "" && $templateContent =~ /  version = "nixos-@stableVersion@"/) {
+                    $stableRevision = fetchRevision("nixos-@stableVersion@");
+                }
+                if ($templateContent =~ /  version = "nixos-@stableVersion@"/ && $stableRevision ne "" ) {
+                    $templateContent =~ s/  version = "nixos-@stableVersion@"/  version = "$stableRevision"/;
+                }
+
                 print STDERR "writing $targetPath...\n";
                 mkpath($targetDir, 0, 0755);
                 write_file($targetPath, $templateContent);
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 5bc5e35fcdb8..c3df78fae226 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -42,6 +42,7 @@ let
   nixos-generate-config = makeProg {
     name = "nixos-generate-config";
     src = ./nixos-generate-config.pl;
+    curl = lib.getExe pkgs.curl;
     perl = "${pkgs.perl.withPackages (p: [ p.FileSlurp ])}/bin/perl";
     hostPlatformSystem = pkgs.stdenv.hostPlatform.system;
     detectvirt = "${config.systemd.package}/bin/systemd-detect-virt";
@@ -86,7 +87,10 @@ let
             (lib.fixedWidthNumber 2 (lib.toInt (lib.elemAt currentVersion 1) + 6))
           ];
       in lib.concatStringsSep "." (if areWeUnstable then previousVersion else currentVersion);
+      thisNixpkgs = builtins.toString ../../../..;
     };
+    inherit (nixos-generate-config.templateDir) stableVersion;
+    nixpkgsVersion = lib.trivial.release;
   };
 
   inherit (pkgs) nixos-option;
