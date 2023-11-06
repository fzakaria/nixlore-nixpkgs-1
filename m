From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncoid: disable PrivateUsers in systemd unit
Date: Mon, 06 Nov 2023 09:16:49 +0000
Message-ID: <265821.patch.eec6d149dd88@nixpkgs.nixlore.dev>
In-Reply-To: <265821@nixpkgs.nixlore.dev>
References: <265821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265821/commits/eec6d149dd88fe3c232408beed8093a635d6bf5c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* leaving PrivateUsers=true appears to break when using zfs-2.2.0

(cherry picked from commit 15ebe5b7c0d8b65568854b26ae068beaf81eda89)
---
 nixos/modules/services/backup/syncoid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
index 0f375455e7ed..1a1df38617b5 100644
--- a/nixos/modules/services/backup/syncoid.nix
+++ b/nixos/modules/services/backup/syncoid.nix
@@ -369,7 +369,7 @@ in
               PrivateDevices = true;
               PrivateMounts = true;
               PrivateNetwork = mkDefault false;
-              PrivateUsers = true;
+              PrivateUsers = false; # Enabling this breaks on zfs-2.2.0
               ProtectClock = true;
               ProtectControlGroups = true;
               ProtectHome = true;
