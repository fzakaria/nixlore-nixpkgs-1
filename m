From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: order pool sync services before final.target
Date: Tue, 08 Oct 2024 19:23:12 +0000
Message-ID: <347329.patch.092494d1851f@nixpkgs.nixlore.dev>
In-Reply-To: <347329@nixpkgs.nixlore.dev>
References: <347329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347329/commits/092494d1851fdd91df7bad33eed77abe2632ecf3
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we don't do this, I think systemd can kill the service(s) before they
finish.
---
 nixos/modules/tasks/filesystems/zfs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 03b67438d7b6..045431eb001e 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -739,6 +739,7 @@ in
           lib.nameValuePair "zfs-sync-${pool}" {
             description = "Sync ZFS pool \"${pool}\"";
             wantedBy = [ "shutdown.target" ];
+            before = [ "final.target" ];
             unitConfig = {
               DefaultDependencies = false;
             };
