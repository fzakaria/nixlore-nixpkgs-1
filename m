From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/config/sysctl: enable common TOCTOU vulnerability mitigations
Date: Thu, 20 Mar 2025 04:45:24 +0000
Message-ID: <391473.patch.e66fede24404@nixpkgs.nixlore.dev>
In-Reply-To: <391473@nixpkgs.nixlore.dev>
References: <391473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391473/commits/e66fede24404418d574a07a3d0fef1c75d166c16
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/sysctl.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
index a45fe8d88d56..c3e3bbcdbda9 100644
--- a/nixos/modules/config/sysctl.nix
+++ b/nixos/modules/config/sysctl.nix
@@ -87,6 +87,28 @@ in
       # the value below is used by default on several other distros.
       "fs.inotify.max_user_instances" = lib.mkDefault 524288;
       "fs.inotify.max_user_watches" = lib.mkDefault 524288;
+
+      # Mitigate some TOCTOU vulnerabilites
+      # cf. https://www.kernel.org/doc/Documentation/admin-guide/sysctl/fs.rst
+      #
+      # Don’t allow O_CREAT open on FIFOs not owned by the user in world‐ or
+      # group‐writable sticky directories (e.g. /tmp), unless owned by the
+      # directory owner
+      "fs.protected_fifos" = lib.mkDefault 2;
+
+      # Don’t allow users to create hardlinks unless they own the source
+      # file or have read/write access to it
+      "fs.protected_hardlinks" = lib.mkDefault 1;
+
+      # Don’t allow O_CREAT open on regular files not owned by user in world‐
+      # or group‐writable sticky directories (e.g. /tmp), unless owned by the
+      # directory owner
+      "fs.protected_regular" = lib.mkDefault 2;
+
+      # Don’t follow symlinks in sticky world‐writable directories (e.g. /tmp),
+      # unless the user ID of the follower matches the symlink, or the
+      # directory owner matches the symlink
+      "fs.protected_symlinks" = lib.mkDefault 1;
     };
   };
 }
