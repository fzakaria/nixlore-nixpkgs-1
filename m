From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] libguestfs-with-appliance: warn in case of version mismatch
Date: Thu, 17 Oct 2024 18:29:03 +0000
Message-ID: <349339.patch.7def24d66eb8@nixpkgs.nixlore.dev>
In-Reply-To: <349339@nixpkgs.nixlore.dev>
References: <349339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349339/commits/7def24d66eb8357ac6d49d1e947d51a902e1c834
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libguestfs-with-appliance/package.nix        | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs-with-appliance/package.nix b/pkgs/by-name/li/libguestfs-with-appliance/package.nix
index 80ecb1ddf2ac..e2f3ad0dae66 100644
--- a/pkgs/by-name/li/libguestfs-with-appliance/package.nix
+++ b/pkgs/by-name/li/libguestfs-with-appliance/package.nix
@@ -1,3 +1,12 @@
-{ libguestfs, libguestfs-appliance }:
+{
+  lib,
+  libguestfs,
+  libguestfs-appliance,
+}:
 
-libguestfs.override { appliance = libguestfs-appliance; }
+# https://github.com/NixOS/nixpkgs/issues/280881
+lib.warnIf (builtins.compareVersions libguestfs.version libguestfs-appliance.version > 0)
+  "libguestfs has a higher version than libguestfs-appliance (${libguestfs.version} > ${libguestfs-appliance.version}), runtime errors may occur!"
+
+  libguestfs.override
+  { appliance = libguestfs-appliance; }
