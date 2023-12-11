From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/41] nixos/filesystems: add systemd dependencies for depends
Date: Mon, 11 Dec 2023 15:09:40 +0000
Message-ID: <273567.patch.6ccccb5831a8@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/6ccccb5831a8f7c9459d97f7b27eb883b38d87f1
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
