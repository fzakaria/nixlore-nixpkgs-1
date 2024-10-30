From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zfs_unstable: expand on unstable nature in long description
Date: Wed, 30 Oct 2024 14:18:00 +0000
Message-ID: <352386.patch.b5e959d3c394@nixpkgs.nixlore.dev>
In-Reply-To: <352386@nixpkgs.nixlore.dev>
References: <352386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352386/commits/b5e959d3c39451f4b26ec66904a9ea7286eba66d
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/generic.nix  | 3 ++-
 pkgs/os-specific/linux/zfs/unstable.nix | 5 +++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index cf1bb132223e..3f6a1c71dc75 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -26,6 +26,7 @@ let
   { version
   , hash
   , kernelModuleAttribute
+  , extraLongDescription ? ""
   , extraPatches ? []
   , rev ? "zfs-${version}"
   , kernelCompatible ? null
@@ -220,7 +221,7 @@ let
         snapshotting, cloning, block devices, deduplication, and more.
 
         ${if buildUser then "This is the userspace tools package." else "This is the kernel module package."}
-      '';
+      '' + extraLongDescription;
       homepage = "https://github.com/openzfs/zfs";
       changelog = "https://github.com/openzfs/zfs/releases/tag/zfs-${version}";
       license = lib.licenses.cddl;
diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
index 0d75c8c7072c..7590481b6efb 100644
--- a/pkgs/os-specific/linux/zfs/unstable.nix
+++ b/pkgs/os-specific/linux/zfs/unstable.nix
@@ -28,4 +28,9 @@ callPackage ./generic.nix args {
   };
 
   hash = "sha256-/INlfiPpRm5JprcORzJJKyjpGIMY1LceY3yZ811uf2A=";
+
+  extraLongDescription = ''
+    This is "unstable" ZFS, and will usually be a pre-release version of ZFS.
+    It may be less well-tested and have critical bugs.
+  '';
 }
