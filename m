From: "Adam" <19240940+ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/vaultwarden-litestream: use tmpfiles.settings, drop redundant interpolation
Date: Thu, 03 Jul 2025 00:43:30 +0000
Message-ID: <421944.patch.79b7b996a6f6@nixpkgs.nixlore.dev>
In-Reply-To: <421944@nixpkgs.nixlore.dev>
References: <421944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421944/commits/79b7b996a6f694dfd29020012095d51835f93866
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vaultwarden-litestream.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/vaultwarden-litestream.nix b/nixos/tests/vaultwarden-litestream.nix
index 962166e0ce6f..aad4fc246843 100644
--- a/nixos/tests/vaultwarden-litestream.nix
+++ b/nixos/tests/vaultwarden-litestream.nix
@@ -77,10 +77,18 @@ in
           };
         };
 
-        tmpfiles.rules = [
-          "d /var/backup 0755 root root -"
-          "d ${backupPath} 0755 litestream litestream -"
-        ];
+        tmpfiles.settings."10-vaultwarden-litestream" = {
+          "/var/backup".d = {
+            mode = "0755";
+            user = "root";
+            group = "root";
+          };
+          ${backupPath}.d = {
+            mode = "0755";
+            user = "litestream";
+            group = "litestream";
+          };
+        };
       };
 
       environment.systemPackages = with pkgs; [
