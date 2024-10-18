From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbsd_snmp3_check: init at 0.55
Date: Fri, 18 Oct 2024 18:54:47 +0000
Message-ID: <349598.patch.12f09fab2e34@nixpkgs.nixlore.dev>
In-Reply-To: <349598@nixpkgs.nixlore.dev>
References: <349598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349598/commits/12f09fab2e34820d75382f92fd9e2eac7895ba11
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openbsd_snmp3_check/default.nix           | 41 +++++++++++++++++++
 .../monitoring/nagios-plugins/plugins.nix     |  1 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix

diff --git a/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix b/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix
new file mode 100644
index 000000000000..62b435a890c9
--- /dev/null
+++ b/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix
@@ -0,0 +1,41 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  openbsd_snmp3_check,
+  python3Packages,
+  testers,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "openbsd_snmp3_check";
+  version = "0.55";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "alexander-naumov";
+    repo = "openbsd_snmp3_check";
+    rev = "v${version}";
+    hash = "sha256-qDYANMvQU72f9wz8os7S1PfBH08AAqhtWLHVuSmkub4=";
+  };
+
+  postInstall = ''
+    install -Dm755 openbsd_snmp3.py $out/bin/openbsd_snmp3.py
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = openbsd_snmp3_check;
+    };
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/alexander-naumov/openbsd_snmp3_check/releases/tag/v${version}";
+    description = "SNMP v3 check for OpenBSD systems state monitoring";
+    homepage = "https://github.com/alexander-naumov/openbsd_snmp3_check";
+    license = with licenses; [ bsd3 ];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ jwillikers ];
+    mainProgram = "openbsd_snmp3.py";
+  };
+}
diff --git a/pkgs/servers/monitoring/nagios-plugins/plugins.nix b/pkgs/servers/monitoring/nagios-plugins/plugins.nix
index c61457de9bd0..d49c914d2a41 100644
--- a/pkgs/servers/monitoring/nagios-plugins/plugins.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/plugins.nix
@@ -13,4 +13,5 @@
 
   inherit (callPackage ./labs_consol_de { }) check_mssql_health check_nwc_health check_ups_health;
   manubulon-snmp-plugins = callPackage ./manubulon-snmp-plugins { };
+  openbsd_snmp3_check = callPackage ./openbsd_snmp3_check { };
 }
