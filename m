From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygeocodio: init at 1.4.0
Date: Wed, 08 Jan 2025 00:36:38 +0000
Message-ID: <371964.patch.7c4e1672a9f3@nixpkgs.nixlore.dev>
In-Reply-To: <371964@nixpkgs.nixlore.dev>
References: <371964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371964/commits/7c4e1672a9f330eefd22f819742f8d7745447f3d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/pygeocodio/default.nix     | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/pygeocodio/default.nix

diff --git a/pkgs/development/python-modules/pygeocodio/default.nix b/pkgs/development/python-modules/pygeocodio/default.nix
new file mode 100644
index 000000000000..f3fd671ed513
--- /dev/null
+++ b/pkgs/development/python-modules/pygeocodio/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  pytestCheckHook,
+  httpretty,
+}:
+
+buildPythonPackage rec {
+  pname = "pygeocodio";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bennylope";
+    repo = "pygeocodio";
+    tag = "v${version}";
+    hash = "sha256-s6sY+iHuWv7+6ydxDWoN9eKiAXw0jeASWiMtz12TTHo=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    requests
+    httpretty
+  ];
+
+  pythonImportsCheck = [ "geocodio" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Python wrapper for the Geocodio geolocation service API";
+    downloadPage = "https://github.com/bennylope/pygeocodio/tree/master";
+    changelog = "https://github.com/bennylope/pygeocodio/blob/v${version}/HISTORY.rst";
+    homepage = "https://www.geocod.io/docs/#introduction";
+    license = with lib.licenses; [ bsd3 ];
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7a341d150247..50b61256f3d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11777,6 +11777,8 @@ self: super: with self; {
 
   pygdbmi = callPackage ../development/python-modules/pygdbmi { };
 
+  pygeocodio = callPackage ../development/python-modules/pygeocodio { };
+
   pygetwindow = callPackage ../development/python-modules/pygetwindow { };
 
   pygit2 = callPackage ../development/python-modules/pygit2 { };
