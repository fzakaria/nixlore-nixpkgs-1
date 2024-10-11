From: "dylan madisetti" <dylan@madisetti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] narwhals: init at 1.9.3
Date: Fri, 11 Oct 2024 22:55:02 +0000
Message-ID: <348012.patch.4e560e16e71e@nixpkgs.nixlore.dev>
In-Reply-To: <348012@nixpkgs.nixlore.dev>
References: <348012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348012/commits/4e560e16e71e2c2939c805339fa07a71ece7ff94
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/narwhals/default.nix       | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/narwhals/default.nix

diff --git a/pkgs/development/python-modules/narwhals/default.nix b/pkgs/development/python-modules/narwhals/default.nix
new file mode 100644
index 000000000000..0b3f565455c1
--- /dev/null
+++ b/pkgs/development/python-modules/narwhals/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  hatchling,
+}:
+let
+  pname = "narwhals";
+  version = "1.9.3";
+in
+buildPythonPackage {
+  inherit pname version;
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Wz9SwCqGcwphFJfm/7rMqj34b8JkcMI+P7QNwrx5Prs=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  pythonImportsCheck = [ "narwhals" ];
+
+  meta = with lib; {
+    description = "Lightweight and extensible compatibility layer between dataframe libraries";
+    homepage = "https://narwhals-dev.github.io/narwhals";
+    changelog = "https://github.com/narwhals-dev/narwhals/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      dmadisetti
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6a3a4e1926e6..8dfeb4cac576 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8779,6 +8779,8 @@ self: super: with self; {
 
   napari-svg = callPackage ../development/python-modules/napari-svg { };
 
+  narwhals = callPackage ../development/python-modules/narwhals { };
+
   nasdaq-data-link = callPackage ../development/python-modules/nasdaq-data-link { };
 
   nats-py = callPackage ../development/python-modules/nats-py { };
