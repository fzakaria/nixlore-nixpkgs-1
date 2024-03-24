From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] nagiosPlugins.check_esxi_hardware: 20200710 -> 20221230
Date: Sun, 24 Mar 2024 22:43:56 +0000
Message-ID: <298757.patch.8715f2d25ba4@nixpkgs.nixlore.dev>
In-Reply-To: <298757@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757/commits/8715f2d25ba41d1c4f784e51de194d5b96b70b48
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Napsty/check_esxi_hardware/compare/20200710...20221230
---
 .../nagios-plugins/check_esxi_hardware/default.nix       | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/check_esxi_hardware/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_esxi_hardware/default.nix
index b54198a132bc..8d5c94fb17aa 100644
--- a/pkgs/servers/monitoring/nagios-plugins/check_esxi_hardware/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/check_esxi_hardware/default.nix
@@ -5,15 +5,15 @@
 }:
 
 python3Packages.buildPythonApplication rec {
-  pname = "check_esxi_hardware";
-  version = "20200710";
+  pname = "check-esxi-hardware";
+  version = "20221230";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "Napsty";
     repo = "check_esxi_hardware";
     rev = "refs/tags/${version}";
-    sha256 = "EC6np/01S+5SA2H9z5psJ9Pq/YoEyGdHL9wHUKKsNas=";
+    hash = "sha256-u0LklUrzj92mzSzD61C/lxA37bx6nWlRzE1+1fcTL14=";
   };
 
   dontBuild = true;
@@ -36,7 +36,8 @@ python3Packages.buildPythonApplication rec {
   '';
 
   meta = {
-    homepage = "https://www.claudiokuenzler.com/nagios-plugins/";
+    homepage = "https://github.com/Napsty/check_esxi_hardware";
+    changelog = "https://github.com/Napsty/check_esxi_hardware/releases/tag/${version}";
     license = lib.licenses.gpl2Plus;
     mainProgram = "check_esxi_hardware";
     maintainers = with lib.maintainers; [ peterhoeg ];
