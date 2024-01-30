From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handheld-daemon: 1.1.0 -> 1.1.4
Date: Tue, 30 Jan 2024 06:08:04 +0000
Message-ID: <284928.patch.49e17924ff9f@nixpkgs.nixlore.dev>
In-Reply-To: <284928@nixpkgs.nixlore.dev>
References: <284928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284928/commits/49e17924ff9f4cce0f6bb6e4a770d8c3f11218a0
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/handheld-daemon.nix | 9 +++++++++
 pkgs/by-name/ha/handheld-daemon/package.nix         | 4 ++--
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
index e8a7a39f441d..ddb0e2cae710 100644
--- a/nixos/modules/services/hardware/handheld-daemon.nix
+++ b/nixos/modules/services/hardware/handheld-daemon.nix
@@ -24,6 +24,15 @@ in
     services.udev.packages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
 
+    environment.sessionVariables = {
+      # This is a `configfs` mount-point for interacting with `hrtimer`.  On
+      # immutable Linuxes, it's `/var/trig_sysfs_config`.  On mutable ones, it's
+      # `/config`.
+      #
+      # See also https://docs.kernel.org/iio/iio_configfs.html
+      HHD_MOUNT_TRIG_SYSFS = "$STATE_DIRECTORY/trig_sysfs_config";
+    };
+
     systemd.services.handheld-daemon = {
       description = "Handheld Daemon";
 
diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
index bb0c9d65bfe1..4b46bd241dd9 100644
--- a/pkgs/by-name/ha/handheld-daemon/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon/package.nix
@@ -8,14 +8,14 @@
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "handheld-daemon";
-  version = "1.1.0";
+  version = "1.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hhd-dev";
     repo = "hhd";
     rev = "v${version}";
-    hash = "sha256-ovLC1BQ98jUaDEMPBzWma4TYSzTF+yE/cMemFdJmqlE=";
+    hash = "sha256-ovLC1BQ98jUaDEMPBzWma4TYSzTF+yE/cMemFd12345678=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
