From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagiosPlugins.check_esxi_hardware: 20241129 -> 20250221
Date: Fri, 14 Mar 2025 20:02:18 +0000
Message-ID: <389925.patch.f51e4420c2a9@nixpkgs.nixlore.dev>
In-Reply-To: <389925@nixpkgs.nixlore.dev>
References: <389925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389925/commits/f51e4420c2a95faef7ceb95b4f47094a78b5f108
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nagios-plugins/check_esxi_hardware/default.nix         | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/check_esxi_hardware/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_esxi_hardware/default.nix
index fac0f7ec530c..7e8ebfbb06f9 100644
--- a/pkgs/servers/monitoring/nagios-plugins/check_esxi_hardware/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/check_esxi_hardware/default.nix
@@ -6,19 +6,20 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "check-esxi-hardware";
-  version = "20241129";
+  version = "20250221";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "Napsty";
     repo = "check_esxi_hardware";
     tag = version;
-    hash = "sha256-XCb70ttZ3sbva7/O+meliIn8vF7dilvRwEP6jZ8PanY=";
+    hash = "sha256-80yru0ltioxNc6goiMKZGTFmfcyHw3N01zd91DXq9lQ=";
   };
 
   dontBuild = true;
 
   dependencies = with python3Packages; [
+    packaging
     pywbem
     requests
     setuptools
@@ -37,7 +38,7 @@ python3Packages.buildPythonApplication rec {
 
   meta = {
     homepage = "https://github.com/Napsty/check_esxi_hardware";
-    changelog = "https://github.com/Napsty/check_esxi_hardware/releases/tag/${version}";
+    changelog = "https://github.com/Napsty/check_esxi_hardware/releases/tag/${src.tag}";
     license = lib.licenses.gpl2Plus;
     mainProgram = "check_esxi_hardware";
     maintainers = with lib.maintainers; [ peterhoeg ];
