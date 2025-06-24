From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] barman: 3.13.3 -> 3.14.1
Date: Tue, 24 Jun 2025 02:37:52 +0000
Message-ID: <419436.patch.b39c9e09254d@nixpkgs.nixlore.dev>
In-Reply-To: <419436@nixpkgs.nixlore.dev>
References: <419436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419436/commits/b39c9e09254d9c78bf8fd5ae5818ad2c5135f5d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d00bf419a2822f8d9c23af5d76086d48978c74a4)
---
 pkgs/by-name/ba/barman/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ba/barman/package.nix b/pkgs/by-name/ba/barman/package.nix
index 5303f302fa88..22a7882acb61 100644
--- a/pkgs/by-name/ba/barman/package.nix
+++ b/pkgs/by-name/ba/barman/package.nix
@@ -4,20 +4,21 @@
   fetchFromGitHub,
   fetchpatch2,
   python3Packages,
+  rsync,
   versionCheckHook,
   nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "barman";
-  version = "3.13.3";
+  version = "3.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EnterpriseDB";
     repo = "barman";
     tag = "release/${version}";
-    hash = "sha256-ffedLH7b/Z1y+yL5EkFJIGdksQZEKc3uu3KOyNc2plw=";
+    hash = "sha256-Z3+PgUJcyG/M05hMmIhRr3HttzHUDx7BGIs44LA/qE4=";
   };
 
   patches = [
@@ -49,12 +50,13 @@ python3Packages.buildPythonApplication rec {
     python-snappy
   ];
 
-  nativeCheckInputs = with python3Packages; [
-    mock
-    pytestCheckHook
+  nativeCheckInputs = [
+    python3Packages.lz4
+    python3Packages.mock
+    python3Packages.pytestCheckHook
+    python3Packages.zstandard
+    rsync
     versionCheckHook
-    zstandard
-    lz4
   ];
 
   disabledTests =
