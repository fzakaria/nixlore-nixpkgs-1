From: "Robin" <robin@robin.town>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mautrix-discord: link to NixOS module test
Date: Sun, 28 Jan 2024 05:08:03 +0000
Message-ID: <284421.patch.b594aeb24e4b@nixpkgs.nixlore.dev>
In-Reply-To: <284421@nixpkgs.nixlore.dev>
References: <284421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284421/commits/b594aeb24e4b5be2b9047f9f4b9f5501abf1d189
X-GitHub-Login: robintown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mautrix-discord/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mautrix-discord/default.nix b/pkgs/servers/mautrix-discord/default.nix
index 73be9bb8ed1d..ace89444122e 100644
--- a/pkgs/servers/mautrix-discord/default.nix
+++ b/pkgs/servers/mautrix-discord/default.nix
@@ -4,6 +4,7 @@
 , olm
 , nix-update-script
 , testers
+, nixosTests
 , mautrix-discord
 }:
 
@@ -29,8 +30,11 @@ buildGoModule rec {
 
   passthru = {
     updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = mautrix-discord;
+    tests = {
+      mautrix-discord = nixosTests.mautrix-discord;
+      version = testers.testVersion {
+        package = mautrix-discord;
+      };
     };
   };
 
