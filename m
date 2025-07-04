From: "Lily Ballard" <lily@ballards.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/libvirtd-autosnapshot: fix option documentation
Date: Fri, 04 Jul 2025 03:54:55 +0000
Message-ID: <422272.patch.67da4887482e@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272/commits/67da4887482ec772888aa84e9c43a109eb022193
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option descriptions for a submodule were referencing config values from
the parent module. This isn't allowed when building the manual, so just
delete those references.
---
 nixos/modules/services/backup/libvirtd-autosnapshot.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/libvirtd-autosnapshot.nix b/nixos/modules/services/backup/libvirtd-autosnapshot.nix
index 51412aa4f810..d2b0a7e87c23 100644
--- a/nixos/modules/services/backup/libvirtd-autosnapshot.nix
+++ b/nixos/modules/services/backup/libvirtd-autosnapshot.nix
@@ -185,7 +185,7 @@ in
                     default = null;
                     description = ''
                       Type of snapshot to create (internal or external).
-                      If not specified, uses global snapshotType (${toString cfg.snapshotType}).
+                      If not specified, uses global snapshotType.
                     '';
                   };
                   keep = lib.mkOption {
@@ -193,7 +193,7 @@ in
                     default = null;
                     description = ''
                       Number of snapshots to keep for this VM.
-                      If not specified, uses global keep (${toString cfg.keep}).
+                      If not specified, uses global keep.
                     '';
                   };
                 };
