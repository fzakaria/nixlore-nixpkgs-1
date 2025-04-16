From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] barman: 3.11.1 -> 3.13.2
Date: Wed, 16 Apr 2025 02:45:10 +0000
Message-ID: <399045.patch.1ed86ad5b0e2@nixpkgs.nixlore.dev>
In-Reply-To: <399045@nixpkgs.nixlore.dev>
References: <399045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399045/commits/1ed86ad5b0e2723a6b5d738dc591821b51df0041
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/barman/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ba/barman/package.nix b/pkgs/by-name/ba/barman/package.nix
index 291ad440a3ee..bbc41c1c0c5e 100644
--- a/pkgs/by-name/ba/barman/package.nix
+++ b/pkgs/by-name/ba/barman/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "barman";
-  version = "3.11.1";
+  version = "3.13.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EnterpriseDB";
     repo = "barman";
     tag = "release/${version}";
-    hash = "sha256-X39XOv8HJdSjMjMMnmB7Gxjseg5k/LuKICTxapcHVsU=";
+    hash = "sha256-CfzDO4u6JL4cLHvs7f1oQqQPc+j1lKng4J9wIBswIpA=";
   };
 
   patches = [ ./unwrap-subprocess.patch ];
@@ -44,6 +44,8 @@ python3Packages.buildPythonApplication rec {
     mock
     pytestCheckHook
     versionCheckHook
+    zstandard
+    lz4
   ];
 
   disabledTests =
@@ -57,13 +59,13 @@ python3Packages.buildPythonApplication rec {
       "test_get_file_mode"
     ];
 
-  meta = with lib; {
+  meta = {
     description = "Backup and Recovery Manager for PostgreSQL";
     homepage = "https://www.pgbarman.org/";
     changelog = "https://github.com/EnterpriseDB/barman/blob/release/${version}/NEWS";
     mainProgram = "barman";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ freezeboy ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ freezeboy ];
+    platforms = lib.platforms.unix;
   };
 }
