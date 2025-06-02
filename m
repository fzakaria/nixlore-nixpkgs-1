From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.misaki: init at 0.9.4
Date: Mon, 02 Jun 2025 02:25:26 +0000
Message-ID: <413100.patch.be2e3b1cc03b@nixpkgs.nixlore.dev>
In-Reply-To: <413100@nixpkgs.nixlore.dev>
References: <413100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413100/commits/be2e3b1cc03b12bde12bf8965ff15dd8c772c287
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/misaki/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/misaki/default.nix

diff --git a/pkgs/development/python-modules/misaki/default.nix b/pkgs/development/python-modules/misaki/default.nix
new file mode 100644
index 000000000000..d8dfe9a8045b
--- /dev/null
+++ b/pkgs/development/python-modules/misaki/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  addict,
+  regex,
+}:
+
+buildPythonPackage rec {
+  pname = "misaki";
+  version = "0.9.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-OWD6Pm3heakO6OYoRGpKT2uMcwtuNBCZnPOWGJ9NnEA=";
+  };
+
+  build-system = [ hatchling ];
+
+  buildInputs = [
+    addict
+    regex
+  ];
+
+  pythonImportsCheck = [ "misaki" ];
+
+  meta = {
+    description = "G2P engine designed for Kokoro models";
+    homepage = "https://pypi.org/project/misaki";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c4c9004ae04d..ff7aac18c2cc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4584,6 +4584,8 @@ self: super: with self; {
 
   espeak-phonemizer = callPackage ../development/python-modules/espeak-phonemizer { };
 
+  espeakng-loader = callPackage ../development/python-modules/espeakng-loader { };
+
   esper = callPackage ../development/python-modules/esper { };
 
   esphome-dashboard-api = callPackage ../development/python-modules/esphome-dashboard-api { };
@@ -7566,6 +7568,8 @@ self: super: with self; {
 
   knx-frontend = callPackage ../development/python-modules/knx-frontend { };
 
+  kokoro = callPackage ../development/python-modules/kokoro { };
+
   kombu = callPackage ../development/python-modules/kombu { };
 
   konnected = callPackage ../development/python-modules/konnected { };
@@ -8960,6 +8964,8 @@ self: super: with self; {
 
   misaka = callPackage ../development/python-modules/misaka { };
 
+  misaki = callPackage ../development/python-modules/misaki { };
+
   misoc = callPackage ../development/python-modules/misoc { };
 
   miss-hit = callPackage ../development/python-modules/miss-hit { };
