From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: Align systemd team and package maintenance with GitHub team membership
Date: Sat, 17 May 2025 02:53:45 +0000
Message-ID: <407799.patch.7d255b3d6bb7@nixpkgs.nixlore.dev>
In-Reply-To: <407799@nixpkgs.nixlore.dev>
References: <407799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407799/commits/7d255b3d6bb7ab31597a6cbf6a1bff2cae9844ba
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix                  | 7 ++++++-
 pkgs/os-specific/linux/systemd/default.nix | 5 +----
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7ccce16b410d..c526db5427e0 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1182,7 +1182,12 @@ with lib.maintainers;
   };
 
   systemd = {
-    members = [ ];
+    members = [
+      flokli
+      arianvp
+      elvishjerricco
+      aanderse
+    ];
     githubTeams = [ "systemd" ];
     scope = "Maintain systemd for NixOS.";
     shortName = "systemd";
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 825ffa4523a9..0d1dbb6eba33 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -1037,10 +1037,7 @@ stdenv.mkDerivation (finalAttrs: {
       ofl
       publicDomain
     ];
-    maintainers = with lib.maintainers; [
-      flokli
-      kloenk
-    ];
+    teams = [ lib.teams.systemd ];
     pkgConfigModules = [
       "libsystemd"
       "libudev"
