From: "Marek Skrobacki" <skrobul@skrobul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keystoneauth-websso: init at 0.2.0
Date: Sat, 01 Mar 2025 14:03:17 +0000
Message-ID: <386101.patch.151d97fb5987@nixpkgs.nixlore.dev>
In-Reply-To: <386101@nixpkgs.nixlore.dev>
References: <386101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386101/commits/151d97fb5987b414fefd3fdb773e4f341bfb6342
X-GitHub-Login: skrobul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  7 +++
 .../keystoneauth-websso/default.nix           | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/keystoneauth-websso/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2f9aebf127ec..2b5a30010459 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21860,6 +21860,13 @@
     name = "Sebastian Kowalak";
     matrix = "@scl:tchncs.de";
   };
+  skrobul = {
+    github = "skrobul";
+    githubId = 183976;
+    name = "Marek Skrobacki";
+    email = "skrobul@skrobul.com";
+    keys = [ { fingerprint = "044A E802 2992 598D E079  7934 8D92 1D0C B9A8 5565"; } ];
+  };
   skyesoss = {
     name = "Skye Soss";
     matrix = "@skyesoss:matrix.org";
diff --git a/pkgs/development/python-modules/keystoneauth-websso/default.nix b/pkgs/development/python-modules/keystoneauth-websso/default.nix
new file mode 100644
index 000000000000..aa6251c9102c
--- /dev/null
+++ b/pkgs/development/python-modules/keystoneauth-websso/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  keystoneauth1,
+  multipart,
+  pythonOlder,
+  setuptools,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "keystoneauth_websso";
+  version = "0.2.0";
+
+  disabled = pythonOlder "3.8";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    tag = "v${version}";
+    owner = "vexxhost";
+    repo = "keystoneauth-websso";
+    hash = "sha256-6Ueu2KJVFEQvhfvVK0lBmhIwA0qxDsqEcXglMXVWanI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    keystoneauth1
+    multipart
+  ];
+
+  nativeCheckInputs = [ poetry-core ];
+  pythonImportsCheck = [ "keystoneauth_websso" ];
+
+  meta = {
+    description = "WebSSO CLI support for OpenStack keystoneauth library";
+    homepage = "https://github.com/vexxhost/keystoneauth-websso";
+    changelog = "https://github.com/vexxhost/keystoneauth-websso/blob/main/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ skrobul ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c9f6b609a007..d4e56aa49b5c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7080,6 +7080,8 @@ self: super: with self; {
 
   keystoneauth1 = callPackage ../development/python-modules/keystoneauth1 { };
 
+  keystoneauth-websso = callPackage ../development/python-modules/keystoneauth-websso { };
+
   keyutils = callPackage ../development/python-modules/keyutils {
     inherit (pkgs) keyutils;
   };
