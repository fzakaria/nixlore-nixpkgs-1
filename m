From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/filesystems: add systemd dependencies for depends
Date: Mon, 11 Dec 2023 21:03:56 +0000
Message-ID: <273642.patch.e6602c999f6d@nixpkgs.nixlore.dev>
In-Reply-To: <273642@nixpkgs.nixlore.dev>
References: <273642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273642/commits/e6602c999f6da2f64974e45f778f58cebbbab369
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, overlay filesystems lack the dependency metadata
required for the systemd-based stage-1 to mount them. This works in
the scripted stage-1 since it mounts the filesystems sequentially, and
the fstab entries are toposorted taking `depends` into account. This
replicates that logic for systemd.
---
 nixos/modules/tasks/filesystems.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 91e30aa4c0af..49f02e88efbb 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -193,7 +193,10 @@ let
          else throw "No device specified for mount point ‘${fs.mountPoint}’.")
       + " " + escape fs.mountPoint
       + " " + fs.fsType
-      + " " + escape (builtins.concatStringsSep "," fs.options)
+      + " " + escape (builtins.concatStringsSep "," (
+        fs.options ++
+        map (path: "x-systemd.requires-mounts-for=${path}") fs.depends
+      ))
       + " 0 " + (if skipCheck fs then "0" else if fs.mountPoint == "/" then "1" else "2")
       + "\n"
     ) fstabFileSystems;
