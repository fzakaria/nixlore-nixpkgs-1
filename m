From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] Avoid top-level `with ...;` in pkgs/development/tools/analysis/uefi-firmware-parser/default.nix
Date: Mon, 25 Mar 2024 21:35:13 +0000
Message-ID: <299022.patch.78f81f0f5fe3@nixpkgs.nixlore.dev>
In-Reply-To: <299022@nixpkgs.nixlore.dev>
References: <299022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299022/commits/78f81f0f5fe311729c181f5965e75dc6939dbbbb
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/uefi-firmware-parser/default.nix        | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/uefi-firmware-parser/default.nix b/pkgs/development/tools/analysis/uefi-firmware-parser/default.nix
index 9981ac8b0388..203a3b72a7fa 100644
--- a/pkgs/development/tools/analysis/uefi-firmware-parser/default.nix
+++ b/pkgs/development/tools/analysis/uefi-firmware-parser/default.nix
@@ -1,6 +1,9 @@
 { lib, python3, fetchFromGitHub }:
 
-with python3.pkgs;
+let
+  inherit (lib) licenses maintainers platforms;
+  inherit (python3.pkgs) buildPythonApplication;
+in
 
 buildPythonApplication rec {
   pname = "uefi-firmware-parser";
@@ -14,7 +17,7 @@ buildPythonApplication rec {
     sha256 = "1yn9vi91j1yxkn0icdnjhgl0qrqqkzyhccj39af4f19q1gdw995l";
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/theopolis/uefi-firmware-parser/";
     description = "Parse BIOS/Intel ME/UEFI firmware related structures: Volumes, FileSystems, Files, etc";
     mainProgram = "uefi-firmware-parser";
