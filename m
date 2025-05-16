From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/journald: drop wanted by if socket does not exist
Date: Fri, 16 May 2025 18:34:24 +0000
Message-ID: <407696.patch.b3fb0b249a96@nixpkgs.nixlore.dev>
In-Reply-To: <407696@nixpkgs.nixlore.dev>
References: <407696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407696/commits/b3fb0b249a96b4aafd71e6c8ac44330365a5efd9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/journald.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
index c30630e04e4b..eb05cfa8ba98 100644
--- a/nixos/modules/system/boot/systemd/journald.nix
+++ b/nixos/modules/system/boot/systemd/journald.nix
@@ -127,13 +127,13 @@ in
         "systemd-journal-catalog-update.service"
         "systemd-journald-sync@.service"
       ]
-      ++ (lib.optional (!config.boot.isContainer) "systemd-journald-audit.socket")
+      ++ lib.optional (!config.boot.isContainer) "systemd-journald-audit.socket"
       ++ [
         "systemd-journald-dev-log.socket"
         "syslog.socket"
       ];
 
-    systemd.sockets.systemd-journald-audit.wantedBy = [
+    systemd.sockets.systemd-journald-audit.wantedBy = lib.mkIf (!config.boot.isContainer) [
       "systemd-journald.service"
       "sockets.target"
     ];
