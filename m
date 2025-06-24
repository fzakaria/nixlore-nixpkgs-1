From: "purpole" <101905225+purpole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sccmhunter: use python3.12
Date: Tue, 24 Jun 2025 18:16:00 +0000
Message-ID: <419644.patch.d0c18c0adc86@nixpkgs.nixlore.dev>
In-Reply-To: <419644@nixpkgs.nixlore.dev>
References: <419644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419644/commits/d0c18c0adc86d4e38cd957708d55353e287bf133
X-GitHub-Login: purpole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sccmhunter/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/sccmhunter/package.nix b/pkgs/by-name/sc/sccmhunter/package.nix
index be7568e72786..2d4a4f773e44 100644
--- a/pkgs/by-name/sc/sccmhunter/package.nix
+++ b/pkgs/by-name/sc/sccmhunter/package.nix
@@ -1,9 +1,11 @@
 {
   lib,
   fetchFromGitHub,
-  python3Packages,
+  # Pinned to Python 3.12 because future-1.0.0 is not supported for Python 3.13:
+  # error: future-1.0.0 not supported for interpreter python3.13
+  python312Packages,
 }:
-python3Packages.buildPythonApplication rec {
+python312Packages.buildPythonApplication rec {
   pname = "sccmhunter";
   version = "1.0.10";
   pyproject = true;
@@ -15,11 +17,11 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-h7P+ry4J26Hm1s9U37t1EDWBaYRL32WA3sk8caA1edg=";
   };
 
-  build-system = with python3Packages; [
+  build-system = with python312Packages; [
     setuptools
   ];
 
-  dependencies = with python3Packages; [
+  dependencies = with python312Packages; [
     cmd2
     cryptography
     impacket
