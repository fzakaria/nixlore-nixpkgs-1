From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] systemdMinimal: retire this and create a compatibility alias
Date: Sun, 29 Oct 2023 12:15:35 +0000
Message-ID: <264163.patch.c8fc14b9699a@nixpkgs.nixlore.dev>
In-Reply-To: <264163@nixpkgs.nixlore.dev>
References: <264163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264163/commits/c8fc14b9699a47d090b4625abf73c63d4609badb
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix |  1 +
 pkgs/top-level/aliases.nix                 |  1 +
 pkgs/top-level/all-packages.nix            | 14 ++++++++------
 3 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 809bf48be1ea..5fd5b4cad4d7 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -382,6 +382,7 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs tools test src/!(rpm|kernel-install|ukify) src/kernel-install/test-kernel-install.sh
   '';
 
+  # It would be great to add "lib" here as well, but we get dependency loops in the outputs.
   outputs = [ "out" "dev" ] ++ (lib.optional (!buildLibsOnly) "man");
 
   nativeBuildInputs =
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d09acce2f0c4..bf1fc668a90f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -865,6 +865,7 @@ mapAliases ({
   swift-im = throw "swift-im has been removed as it is unmaintained and depends on deprecated Python 2 / Qt WebKit"; # Added 2023-01-06
   swtpm-tpm2 = swtpm; # Added 2021-02-26
   syncthing-cli = syncthing; # Added 2021-04-06
+  systemdMinimal = systemd;  # Added 2023-10-19
 
   ### T ###
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af24fd428dba..59b12c11e552 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28756,8 +28756,14 @@ with pkgs;
       guiSupport = false;
     };
   };
-  systemdMinimal = systemd.override {
-    pname = "systemd-minimal";
+
+  # This derivation only contains libudev and libsystemd built with
+  # minimal dependencies. This is useful for breaking dependency loops
+  # with pkgs.systemd.
+  systemdLibs = systemd.override {
+    pname = "systemd-minimal-libs";
+    buildLibsOnly = true;
+
     withAcl = false;
     withAnalyze = false;
     withApparmor = false;
@@ -28796,10 +28802,6 @@ with pkgs;
     withUkify = false;
     withBootloader = false;
   };
-  systemdLibs = systemdMinimal.override {
-    pname = "systemd-minimal-libs";
-    buildLibsOnly = true;
-  };
 
   udev =
     if (with stdenv.hostPlatform; isLinux && isStatic) then libudev-zero
