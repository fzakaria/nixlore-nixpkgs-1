From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] nagiosPlugins.check_systemd: format with nixfmt-rfc-style
Date: Sun, 24 Mar 2024 22:43:46 +0000
Message-ID: <298757.patch.bfe3013989b9@nixpkgs.nixlore.dev>
In-Reply-To: <298757@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757/commits/bfe3013989b96f1fa4665bd26974db3774e0ab43
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nagios-plugins/check_systemd/default.nix  | 29 ++++++++++++-------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/check_systemd/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_systemd/default.nix
index fe1500d53f54..8ca3de991cb1 100644
--- a/pkgs/servers/monitoring/nagios-plugins/check_systemd/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/check_systemd/default.nix
@@ -1,4 +1,8 @@
-{ fetchFromGitHub, python3Packages, lib }:
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "check_systemd";
@@ -7,11 +11,13 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "Josef-Friedrich";
     repo = pname;
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     sha256 = "11sc0gycxzq1vfvin501jnwnky2ky6ns64yjiw8vq9vmkbf8nni6";
   };
 
-  propagatedBuildInputs = with python3Packages; [ nagiosplugin ];
+  dependencies = with python3Packages; [
+    nagiosplugin
+  ];
 
   postInstall = ''
     # check_systemd is only a broken stub calling check_systemd.py
@@ -24,15 +30,18 @@ python3Packages.buildPythonApplication rec {
     find test -name "*.py" -execdir sed -i "s@./check_systemd.py@$out/bin/check_systemd@" '{}' ";"
     export PATH=$PATH:$out/bin
   '';
-  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
 
-  meta = with lib; {
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/Josef-Friedrich/check_systemd/releases";
     description = "Nagios / Icinga monitoring plugin to check systemd for failed units";
+    homepage = "https://github.com/Josef-Friedrich/check_systemd";
+    license = lib.licenses.lgpl2Only;
     mainProgram = "check_systemd";
-    inherit (src.meta) homepage;
-    changelog = "https://github.com/Josef-Friedrich/check_systemd/releases";
-    maintainers = with maintainers; [ symphorien ];
-    license = licenses.lgpl2Only;
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ symphorien ];
+    platforms = lib.platforms.linux;
   };
 }
