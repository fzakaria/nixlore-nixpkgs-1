From: "Sam Grimee" <sgrimee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] librenms: add missing runtime dependencies
Date: Tue, 28 May 2024 16:15:38 +0000
Message-ID: <315390.patch.94f536c38371@nixpkgs.nixlore.dev>
In-Reply-To: <315390@nixpkgs.nixlore.dev>
References: <315390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315390/commits/94f536c38371ccdaa25ee9dcc3c7c81e0435488d
X-GitHub-Login: sgrimee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds packages required by LibreNMS features. They are currently configured in the librenms module,
but not available at runtime, causing some functionality to fail, e.g. graphs not rendered because
rrdtool is missing, or services not working because monitoring-plugins are not available.
This fixes the issue by adding the packages to buildInputs.
---
 pkgs/servers/monitoring/librenms/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/servers/monitoring/librenms/default.nix b/pkgs/servers/monitoring/librenms/default.nix
index b286388902c0..4ba6a97b6c38 100644
--- a/pkgs/servers/monitoring/librenms/default.nix
+++ b/pkgs/servers/monitoring/librenms/default.nix
@@ -38,7 +38,18 @@ in phpPackage.buildComposerProject rec {
   php = phpPackage;
 
   buildInputs = [
+    graphviz
+    ipmitool
+    libvirt
+    monitoring-plugins
+    mtr
+    net-snmp
+    nfdump
+    nmap
+    rrdtool
+    system-sendmail
     unixtools.whereis
+    whois
     (python3.withPackages (ps: with ps; [
       pymysql
       python-dotenv
