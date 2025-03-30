From: "Continous" <continous159@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.decora-wifi: init at 1.4
Date: Sun, 30 Mar 2025 09:36:18 +0000
Message-ID: <394560.patch.d56c66433cfb@nixpkgs.nixlore.dev>
In-Reply-To: <394560@nixpkgs.nixlore.dev>
References: <394560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394560/commits/d56c66433cfb6851d8f618d5e9e08d143884fc35
X-GitHub-Login: Continous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/decora-wifi/default.nix    | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/decora-wifi/default.nix

diff --git a/pkgs/development/python-modules/decora-wifi/default.nix b/pkgs/development/python-modules/decora-wifi/default.nix
new file mode 100644
index 000000000000..1945c5a4a338
--- /dev/null
+++ b/pkgs/development/python-modules/decora-wifi/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  requests,
+  inflect,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "decora_wifi";
+  version = "1.4";
+  pyproject = true;
+
+  #No tag in github, so fetchPypi is OK to use.
+  src = fetchPypi {
+    pname = "decora_wifi";
+    inherit version;
+    hash = "sha256-BIQssxEpwCIyj5z0N2ev9cJr/y907g0Lb7h5iD9dApM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    requests
+    inflect
+  ];
+  pythonImportsCheck = [ "decora_wifi" ];
+
+  # No tests in Pypi source
+  doCheck = false;
+
+  meta = {
+    description = "Python library for controlling Leviton Decora Smart Wi-Fi devices";
+    homepage = "https://github.com/tlyakhov/python-decora_wifi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Continous ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7aaf06856b21..36518f7cea1c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3271,6 +3271,8 @@ self: super: with self; {
 
   decopatch = callPackage ../development/python-modules/decopatch { };
 
+  decora-wifi = callPackage ../development/python-modules/decora-wifi { };
+
   decorator = callPackage ../development/python-modules/decorator { };
 
   deebot-client = callPackage ../development/python-modules/deebot-client { };
