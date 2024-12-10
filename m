From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cupsd: Fix permissions on shared directories
Date: Tue, 10 Dec 2024 16:05:58 +0000
Message-ID: <363968.patch.092063e155c7@nixpkgs.nixlore.dev>
In-Reply-To: <363968@nixpkgs.nixlore.dev>
References: <363968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363968/commits/092063e155c79c00c39b80c64816d1af854cb4fc
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/var/cache`, `/var/lib`, and `/var/spool` all have 0755 permissions by
default, so should probably be created as such in this script.

See #357447 for discussion.

(cherry picked from commit 7389d32232d572a9b40d99f5c159cda9c361e9ca)
---
 nixos/modules/services/printing/cupsd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index c916839f126c..78251b3721a7 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -384,6 +384,7 @@ in
         preStart = lib.optionalString cfg.stateless ''
           rm -rf /var/cache/cups /var/lib/cups /var/spool/cups
         '' + ''
+            (umask 022 && mkdir -p /var/cache /var/lib /var/spool)
             (umask 077 && mkdir -p /var/cache/cups /var/spool/cups)
             (umask 022 && mkdir -p ${cfg.tempDir} /var/lib/cups)
             # While cups will automatically create self-signed certificates if accessed via TLS,
