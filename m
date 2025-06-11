From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: add nixos-rebuild team
Date: Wed, 11 Jun 2025 10:30:26 +0000
Message-ID: <415814.patch.bd39618298f3@nixpkgs.nixlore.dev>
In-Reply-To: <415814@nixpkgs.nixlore.dev>
References: <415814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415814/commits/bd39618298f30cf036db872de1ea43641d5a0749
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f92bc6c218df3fef1fe743ac5996375b91366646)
---
 maintainers/team-list.nix                        | 7 +++++++
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix     | 3 ++-
 pkgs/os-specific/linux/nixos-rebuild/default.nix | 6 ++----
 3 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index fd2734bc3a5a..5920fa688b68 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -921,6 +921,13 @@ with lib.maintainers;
     shortName = "NGI";
   };
 
+  nixos-rebuild = {
+    members = [ thiagokokada ];
+    scope = "Maintain nixos-rebuild(-ng).";
+    shortName = "nixos-rebuild";
+    enableFeatureFreezePing = true;
+  };
+
   node = {
     members = [ winter ];
     scope = "Maintain Node.js runtimes and build tooling.";
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index 7e1841ceb615..8590cc90549a 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -132,7 +132,8 @@ python3Packages.buildPythonApplication rec {
     description = "Rebuild your NixOS configuration and switch to it, on local hosts and remote";
     homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ni/nixos-rebuild-ng";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.thiagokokada ];
+    maintainers = [ ];
+    teams = [ lib.teams.nixos-rebuild ];
     mainProgram = executable;
   };
 }
diff --git a/pkgs/os-specific/linux/nixos-rebuild/default.nix b/pkgs/os-specific/linux/nixos-rebuild/default.nix
index 8e8f7f44b103..13d0a6991133 100644
--- a/pkgs/os-specific/linux/nixos-rebuild/default.nix
+++ b/pkgs/os-specific/linux/nixos-rebuild/default.nix
@@ -81,10 +81,8 @@ substitute {
     description = "Rebuild your NixOS configuration and switch to it, on local hosts and remote";
     homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/os-specific/linux/nixos-rebuild";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      Profpatsch
-      thiagokokada
-    ];
+    maintainers = [ lib.maintainers.Profpatsch ];
+    teams = [ lib.teams.nixos-rebuild ];
     mainProgram = "nixos-rebuild";
   };
 }
