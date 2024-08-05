From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] updated xnode admin service commit hash (temporary measure)
Date: Mon, 05 Aug 2024 04:06:41 +0000
Message-ID: <332392.patch.e5eb3794c710@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/e5eb3794c7109ec79fcb8dc1f766ef54fca0c04d
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 packages/xnode-admin/default.nix | 5 ++---
 services/xnode-admin.nix         | 2 +-
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/packages/xnode-admin/default.nix b/packages/xnode-admin/default.nix
index 09a29d351c4d..585fbff535c1 100644
--- a/packages/xnode-admin/default.nix
+++ b/packages/xnode-admin/default.nix
@@ -13,8 +13,8 @@ python3Packages.buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Openmesh-Network";
     repo = pname;
-    rev = "8a6e20a74ee62ea88d3374d94de3dad7fa1abdb6";
-    sha256 = "1a16kf0rxvjmwhwgmflk3qffjcs82h3svm3z81xm9cqb7mhj4vbq"; # Unfinished commit
+    rev = "572ef943713fda0ef7a90f59b43980b7307f2b15";
+    sha256 = "18bhc64yyrcmbb6fblg1b6a6nmmy01hyalnphl01jawki83mrfbi";
   };
 
   nativeBuildInputs = [
@@ -25,7 +25,6 @@ python3Packages.buildPythonPackage rec {
     pkgs.python311Packages.gitpython
   ];
 
-
   meta = with lib; {
       homepage = "https://openmesh.network/";
       description = "Agent service for Xnode reconfiguration and management";
diff --git a/services/xnode-admin.nix b/services/xnode-admin.nix
index 8fa597e1a5a5..b5a4a2223aba 100644
--- a/services/xnode-admin.nix
+++ b/services/xnode-admin.nix
@@ -15,7 +15,7 @@ in
 
     localDir = mkOption {
       type = types.str;
-      default = "/xnode/config";
+      default = "/xnode/config.nix";
       description = "Local repository for nix configurations, typically a cloned git repository.";
     };
 
