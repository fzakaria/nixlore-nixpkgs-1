From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python312Packages.netbox-plugin-dns: init at 1.1.7
Date: Sat, 18 Jan 2025 19:16:04 +0000
Message-ID: <374868.patch.2fc48329aa56@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/2fc48329aa56ed2d84f29b1c4e465d5ae0b36c17
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/netbox-dns/default.nix     | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/netbox-dns/default.nix

diff --git a/pkgs/development/python-modules/netbox-dns/default.nix b/pkgs/development/python-modules/netbox-dns/default.nix
new file mode 100644
index 000000000000..b08b3a845198
--- /dev/null
+++ b/pkgs/development/python-modules/netbox-dns/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  dnspython,
+}:
+buildPythonPackage rec {
+  pname = "netbox-plugin-dns";
+  version = "1.1.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "peteeckel";
+    repo = "netbox-plugin-dns";
+    tag = version;
+    hash = "sha256-wrVTsVKjGPJCIoSo6uuWtorJBjn4Kh2kYkBXxM88kCo";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    dnspython
+  ];
+
+  # pythonImportsCheck fails due to improperly configured django app
+
+  meta = {
+    description = "Netbox plugin for managing DNS data";
+    homepage = "https://github.com/peteeckel/netbox-plugin-dns";
+    changelog = "https://github.com/peteeckel/netbox-plugin-dns/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c53b3273d646..d844d821d701 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9162,6 +9162,8 @@ self: super: with self; {
 
   netbox-bgp = callPackage ../development/python-modules/netbox-bgp { };
 
+  netbox-dns = callPackage ../development/python-modules/netbox-dns { };
+
   netbox-documents = callPackage ../development/python-modules/netbox-documents { };
 
   netbox-interface-synchronization = callPackage ../development/python-modules/netbox-interface-synchronization { };
