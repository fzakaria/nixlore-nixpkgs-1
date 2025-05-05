From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] barman: 3.13.2 -> 3.13.3
Date: Mon, 05 May 2025 19:04:44 +0000
Message-ID: <404448.patch.1bfbc40ece9d@nixpkgs.nixlore.dev>
In-Reply-To: <404448@nixpkgs.nixlore.dev>
References: <404448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404448/commits/1bfbc40ece9d53bcedb501aa392c7fb875a99e31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/barman/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/barman/package.nix b/pkgs/by-name/ba/barman/package.nix
index bbc41c1c0c5e..f5696dcab8f5 100644
--- a/pkgs/by-name/ba/barman/package.nix
+++ b/pkgs/by-name/ba/barman/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "barman";
-  version = "3.13.2";
+  version = "3.13.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EnterpriseDB";
     repo = "barman";
     tag = "release/${version}";
-    hash = "sha256-CfzDO4u6JL4cLHvs7f1oQqQPc+j1lKng4J9wIBswIpA=";
+    hash = "sha256-ffedLH7b/Z1y+yL5EkFJIGdksQZEKc3uu3KOyNc2plw=";
   };
 
   patches = [ ./unwrap-subprocess.patch ];
@@ -62,7 +62,7 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "Backup and Recovery Manager for PostgreSQL";
     homepage = "https://www.pgbarman.org/";
-    changelog = "https://github.com/EnterpriseDB/barman/blob/release/${version}/NEWS";
+    changelog = "https://github.com/EnterpriseDB/barman/blob/release/${src.tag}/NEWS";
     mainProgram = "barman";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ freezeboy ];
