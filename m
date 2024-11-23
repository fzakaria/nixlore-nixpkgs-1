From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.flask-allowed-hosts: init at 1.1.2
Date: Sat, 23 Nov 2024 09:04:19 +0000
Message-ID: <358355.patch.14d45d52fecd@nixpkgs.nixlore.dev>
In-Reply-To: <358355@nixpkgs.nixlore.dev>
References: <358355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358355/commits/14d45d52fecd3cd932c3904ad915861e0c478804
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 717e0a53ec2394aabb45b2d3ec2dfc471007d331)
---
 .../flask-allowed-hosts/default.nix           | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-allowed-hosts/default.nix

diff --git a/pkgs/development/python-modules/flask-allowed-hosts/default.nix b/pkgs/development/python-modules/flask-allowed-hosts/default.nix
new file mode 100644
index 000000000000..0d50d9fda344
--- /dev/null
+++ b/pkgs/development/python-modules/flask-allowed-hosts/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  flask,
+}:
+
+buildPythonPackage rec {
+  pname = "flask-allowed-hosts";
+  version = "1.1.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "flask_allowed_hosts";
+    hash = "sha256-l25bZlJkOVI+S+HtAK22ZGULP95evx2NASA9ViIax7Q=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ flask ];
+
+  pythonImportsCheck = [ "flask_allowed_hosts" ];
+
+  meta = with lib; {
+    description = "Flask extension that helps you limit access to your API endpoints";
+    homepage = "https://github.com/riad-azz/flask-allowedhosts";
+    license = licenses.mit;
+    maintainers = with maintainers; [ erictapen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07b7f355e09b..0e4c6b20803b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4588,6 +4588,8 @@ self: super: with self; {
 
   flask-admin = callPackage ../development/python-modules/flask-admin { };
 
+  flask-allowed-hosts = callPackage ../development/python-modules/flask-allowed-hosts { };
+
   flask-api = callPackage ../development/python-modules/flask-api { };
 
   flask-appbuilder = callPackage ../development/python-modules/flask-appbuilder { };
