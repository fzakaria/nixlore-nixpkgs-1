From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.potracer: init at 0.0.4
Date: Mon, 16 Oct 2023 02:43:38 +0000
Message-ID: <261311.patch.06ad090686a2@nixpkgs.nixlore.dev>
In-Reply-To: <261311@nixpkgs.nixlore.dev>
References: <261311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261311/commits/06ad090686a2afdd9bc253e5db698744304b8f6f
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/potracer/default.nix       | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/potracer/default.nix

diff --git a/pkgs/development/python-modules/potracer/default.nix b/pkgs/development/python-modules/potracer/default.nix
new file mode 100644
index 000000000000..a27f3b0d5760
--- /dev/null
+++ b/pkgs/development/python-modules/potracer/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, numpy
+}:
+
+let
+  pname = "potracer";
+  version = "0.0.4";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-MsvbmERGBmvPvotgAUKlS5D6baJ0tpIZRzIF1uTAlxM=";
+  };
+
+  propagatedBuildInputs = [ numpy ];
+
+  # no upstream tests
+  doCheck = false;
+
+  meta = {
+    description = "Pure Python Port of Potrace";
+    homepage = "https://github.com/tatarize/potrace";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ jfvillablanca ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 06d5d17d87b8..29d067270fb7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9398,6 +9398,8 @@ self: super: with self; {
 
   potr = callPackage ../development/python-modules/potr { };
 
+  potracer = callPackage ../development/python-modules/potracer { };
+
   power = callPackage ../development/python-modules/power { };
 
   powerline = callPackage ../development/python-modules/powerline { };
