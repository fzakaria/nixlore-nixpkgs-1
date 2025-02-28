From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: (services.firefox-syncserver) add mysql expectations
Date: Fri, 28 Feb 2025 22:22:54 +0000
Message-ID: <385919.patch.309039a14aff@nixpkgs.nixlore.dev>
In-Reply-To: <385919@nixpkgs.nixlore.dev>
References: <385919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385919/commits/309039a14aff6439c9f85f1c511fe06e563d6454
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing documentation did not create the necessary database and
give the user permission, so the minimal configuration was incomplete.
---
 .../services/networking/firefox-syncserver.md       | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/firefox-syncserver.md b/nixos/modules/services/networking/firefox-syncserver.md
index f6b515e67f15..31f2907c6ed7 100644
--- a/nixos/modules/services/networking/firefox-syncserver.md
+++ b/nixos/modules/services/networking/firefox-syncserver.md
@@ -8,7 +8,18 @@ The absolute minimal configuration for the sync server looks like this:
 
 ```nix
 {
-  services.mysql.package = pkgs.mariadb;
+  services.mysql = {
+    ensureDatabases = [ "firefox_syncserver" ];
+    ensureUsers = [
+      {
+        name = "firefox-syncserver";
+        ensurePermissions = {
+          "firefox_syncserver.*" = "ALL PRIVILEGES";
+        };
+      }
+    ];
+    package = pkgs.mariadb;
+  };
 
   services.firefox-syncserver = {
     enable = true;
