From: "Valentin Gagarin" <valentin@gagarin.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agorakit: unbreak by setting valid database package
Date: Tue, 26 Nov 2024 00:50:08 +0000
Message-ID: <359164.patch.cb714c39f681@nixpkgs.nixlore.dev>
In-Reply-To: <359164@nixpkgs.nixlore.dev>
References: <359164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359164/commits/cb714c39f68186eac137d7681f52a4058d926f1c
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/agorakit.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
index ed4a0a7dc4ab..f8c9f1db370b 100644
--- a/nixos/modules/services/web-apps/agorakit.nix
+++ b/nixos/modules/services/web-apps/agorakit.nix
@@ -325,7 +325,7 @@ in
 
     services.mysql = mkIf db.createLocally {
       enable = true;
-      package = mkDefault pkgs.mysql;
+      package = mkDefault pkgs.mariadb;
       ensureDatabases = [ db.name ];
       ensureUsers = [
         {
