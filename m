From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manubulon-snmp-plugins: use versionCheckHook
Date: Mon, 02 Dec 2024 13:45:13 +0000
Message-ID: <361091.patch.0013710590e1@nixpkgs.nixlore.dev>
In-Reply-To: <361091@nixpkgs.nixlore.dev>
References: <361091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361091/commits/0013710590e1e0c8087b12b2de476b8b63805158
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manubulon-snmp-plugins/default.nix           | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/manubulon-snmp-plugins/default.nix b/pkgs/servers/monitoring/nagios-plugins/manubulon-snmp-plugins/default.nix
index 3cc270557a01..1a9899745b88 100644
--- a/pkgs/servers/monitoring/nagios-plugins/manubulon-snmp-plugins/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/manubulon-snmp-plugins/default.nix
@@ -2,11 +2,10 @@
   fetchFromGitHub,
   lib,
   makeWrapper,
-  manubulon-snmp-plugins,
   nix-update-script,
   perlPackages,
   stdenv,
-  testers,
+  versionCheckHook,
 }:
 stdenv.mkDerivation rec {
   pname = "manubulon-snmp-plugins";
@@ -46,14 +45,15 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/check_snmp_int.pl";
+  preVersionCheck = ''
+    version=${builtins.head (lib.splitString "-" version)}
+  '';
+
   passthru = {
     updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
-    tests.version = testers.testVersion {
-      package = manubulon-snmp-plugins;
-      # Program returns status code 3
-      command = "check_snmp_int.pl --version || true";
-      version = builtins.head (lib.splitString "-" version);
-    };
   };
 
   meta = {
