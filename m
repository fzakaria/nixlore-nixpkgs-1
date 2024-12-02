From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check_interfaces: use versionCheckHook
Date: Mon, 02 Dec 2024 13:22:09 +0000
Message-ID: <361084.patch.002513aeea90@nixpkgs.nixlore.dev>
In-Reply-To: <361084@nixpkgs.nixlore.dev>
References: <361084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361084/commits/002513aeea903d5517a80b096cbc68a477c1d51e
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nagios-plugins/check_interfaces/default.nix          | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix
index 9fb4ab26ed31..ce90058b04bf 100644
--- a/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix
@@ -1,11 +1,10 @@
 {
-  check_interfaces,
   fetchurl,
   lib,
   net-snmp,
   nix-update-script,
   stdenv,
-  testers,
+  versionCheckHook,
 }:
 stdenv.mkDerivation rec {
   pname = "check_interfaces";
@@ -27,11 +26,11 @@ stdenv.mkDerivation rec {
     rm --recursive $out/include
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru = {
     updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = check_interfaces;
-    };
   };
 
   meta = {
