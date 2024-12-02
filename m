From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbsd_snmp3_check: use checkVersionHook
Date: Mon, 02 Dec 2024 13:24:33 +0000
Message-ID: <361085.patch.2d0447130cb6@nixpkgs.nixlore.dev>
In-Reply-To: <361085@nixpkgs.nixlore.dev>
References: <361085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361085/commits/2d0447130cb64e63e72c35dbe36e38be1694b9f7
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nagios-plugins/openbsd_snmp3_check/default.nix        | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix b/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix
index 36ca174a8e66..6a60b4c71c46 100644
--- a/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix
@@ -2,9 +2,8 @@
   fetchFromGitHub,
   lib,
   nix-update-script,
-  openbsd_snmp3_check,
   python3Packages,
-  testers,
+  versionCheckHook,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "openbsd_snmp3_check";
@@ -22,11 +21,10 @@ python3Packages.buildPythonApplication rec {
     install -Dm755 openbsd_snmp3.py $out/bin/openbsd_snmp3.py
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru = {
     updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = openbsd_snmp3_check;
-    };
   };
 
   meta = {
