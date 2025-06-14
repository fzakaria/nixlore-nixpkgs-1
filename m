From: "Ming-Chuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.python-wayland-extra: init at 0.7.0
Date: Sat, 14 Jun 2025 01:04:37 +0000
Message-ID: <416567.patch.04c2037a7799@nixpkgs.nixlore.dev>
In-Reply-To: <416567@nixpkgs.nixlore.dev>
References: <416567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416567/commits/04c2037a77995f36293257da7cd4e968f9315360
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../python-wayland-extra/default.nix          | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-wayland-extra/default.nix

diff --git a/pkgs/development/python-modules/python-wayland-extra/default.nix b/pkgs/development/python-modules/python-wayland-extra/default.nix
new file mode 100644
index 000000000000..2a91e2729ab6
--- /dev/null
+++ b/pkgs/development/python-modules/python-wayland-extra/default.nix
@@ -0,0 +1,48 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  hatchling,
+  black,
+  lxml,
+  pytest,
+  requests,
+  ruff,
+}:
+
+buildPythonPackage rec {
+  pname = "python-wayland-extra";
+  version = "0.7.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "python_wayland_extra";
+    hash = "sha256-HSBOCWP3o/BHmg3LO+LU+GpYkEYSqdljjYcEPdOnxZk=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "black", "lxml", "requests", "pytest", "ruff"' ""
+  '';
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    lxml
+    requests
+  ];
+
+  # requires working wayland display
+  doCheck = false;
+
+  pythonImportsCheck = [ "wayland" ];
+
+  meta = {
+    description = "Implementation of the Wayland protocol with no external dependencies";
+    homepage = "https://github.com/dennisrijsdijk/python-wayland-extra";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sifmelcara ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3d37154edde5..aacdad283737 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15593,6 +15593,8 @@ self: super: with self; {
 
   python-watcherclient = callPackage ../development/python-modules/python-watcherclient { };
 
+  python-wayland-extra = callPackage ../development/python-modules/python-wayland-extra { };
+
   python-whois = callPackage ../development/python-modules/python-whois { };
 
   python-wink = callPackage ../development/python-modules/python-wink { };
