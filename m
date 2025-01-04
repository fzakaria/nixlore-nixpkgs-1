From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python313Packages.netbox-plugin-prometheus-sd: add missing inputs
Date: Sat, 04 Jan 2025 21:53:56 +0000
Message-ID: <370989.patch.f6d84474d0a3@nixpkgs.nixlore.dev>
In-Reply-To: <370989@nixpkgs.nixlore.dev>
References: <370989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370989/commits/f6d84474d0a3e45e56f3a600304fd3387af6556b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox-plugin-prometheus-sd/default.nix           | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
index 75f5fb754ef4..df7f71e0ff2e 100644
--- a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
+++ b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
@@ -1,7 +1,9 @@
 {
   lib,
   buildPythonPackage,
+  django,
   fetchFromGitHub,
+  netaddr,
   netbox,
   poetry-core,
   pythonOlder,
@@ -24,10 +26,17 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail 'version = "0.0.0"' 'version = "${version}"'
+    substituteInPlace netbox_prometheus_sd/__init__.py \
+      --replace-fail "from extras.plugins import PluginConfig" "from netbox.plugins import PluginConfig"
   '';
-  
+
   build-system = [ poetry-core ];
 
+  dependencies = [
+    django
+    netaddr
+  ];
+
   nativeCheckInputs = [ netbox ];
 
   preFixup = ''
