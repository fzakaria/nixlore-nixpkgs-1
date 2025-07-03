From: "Yuchen He" <yuchenhe126@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s-tui: 1.1.6 -> 1.2.0
Date: Thu, 03 Jul 2025 17:22:00 +0000
Message-ID: <422155.patch.3ed3dc16466e@nixpkgs.nixlore.dev>
In-Reply-To: <422155@nixpkgs.nixlore.dev>
References: <422155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422155/commits/3ed3dc16466ebff0b33b9cc7f337b48750a18d3b
X-GitHub-Login: Lilacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yuchen He <yuchenhe126@gmail.com>
---
 pkgs/by-name/s-/s-tui/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/s-/s-tui/package.nix b/pkgs/by-name/s-/s-tui/package.nix
index 7f50fe06a09f..4ff7501d7482 100644
--- a/pkgs/by-name/s-/s-tui/package.nix
+++ b/pkgs/by-name/s-/s-tui/package.nix
@@ -2,25 +2,29 @@
   lib,
   stdenv,
   python3Packages,
-  fetchPypi,
+  fetchFromGitHub,
   nix-update-script,
   s-tui,
   testers,
+  stress,
 }:
 
 python3Packages.buildPythonPackage rec {
   pname = "s-tui";
-  version = "1.1.6";
+  version = "1.2.0";
   format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-nSdpnM8ubodlPwmvdmNFTn9TsS8i7lWBZ2CifMHDe1c=";
+  src = fetchFromGitHub {
+    owner = "amanusk";
+    repo = "s-tui";
+    tag = "v${version}";
+    hash = "sha256-VdQSDRDdRO6jHSuscOQZXnVM6nWHaXRfR4sZ3x5lriI=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
-    urwid
-    psutil
+  propagatedBuildInputs = [
+    python3Packages.urwid
+    python3Packages.psutil
+    stress
   ];
 
   passthru = {
@@ -32,7 +36,7 @@ python3Packages.buildPythonPackage rec {
     homepage = "https://amanusk.github.io/s-tui/";
     description = "Stress-Terminal UI monitoring tool";
     license = licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = with maintainers; [ lilacious ];
     broken = stdenv.hostPlatform.isDarwin; # https://github.com/amanusk/s-tui/issues/49
     mainProgram = "s-tui";
   };
