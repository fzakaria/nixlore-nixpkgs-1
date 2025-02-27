From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libguestfs-with-appliance: relax version check & use provided libguestfsCompatible
Date: Thu, 27 Feb 2025 10:15:53 +0000
Message-ID: <385519.patch.cc608b024059@nixpkgs.nixlore.dev>
In-Reply-To: <385519@nixpkgs.nixlore.dev>
References: <385519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385519/commits/cc608b0240594fd87737c634cebb26c20c6382db
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libguestfs-with-appliance/package.nix  | 22 ++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs-with-appliance/package.nix b/pkgs/by-name/li/libguestfs-with-appliance/package.nix
index e2f3ad0dae66..255177a193ba 100644
--- a/pkgs/by-name/li/libguestfs-with-appliance/package.nix
+++ b/pkgs/by-name/li/libguestfs-with-appliance/package.nix
@@ -4,9 +4,25 @@
   libguestfs-appliance,
 }:
 
+let
+  appliance = libguestfs-appliance;
+  # check explicit forward compatibility declaration:
+  # then do not warn if older appliance if known to work fine with newer libguestfs
+  libguestfsCompatible =
+    if lib.hasAttr "libguestfsCompatible" appliance then
+      appliance.libguestfsCompatible libguestfs
+    else
+      false;
+in
 # https://github.com/NixOS/nixpkgs/issues/280881
-lib.warnIf (builtins.compareVersions libguestfs.version libguestfs-appliance.version > 0)
-  "libguestfs has a higher version than libguestfs-appliance (${libguestfs.version} > ${libguestfs-appliance.version}), runtime errors may occur!"
+lib.warnIf
+  (
+    builtins.compareVersions (lib.versions.majorMinor libguestfs.version) (
+      lib.versions.majorMinor appliance.version
+    ) > 0
+    && !libguestfsCompatible
+  )
+  "libguestfs has a different version than ${appliance.pname} (${libguestfs.version} > ${appliance.version}), runtime errors may occur!"
 
   libguestfs.override
-  { appliance = libguestfs-appliance; }
+  { inherit appliance; }
