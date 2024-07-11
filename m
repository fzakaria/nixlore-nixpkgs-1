From: "liam-murphy14" <liam.murphy137@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nodriver: init at 0.34
Date: Thu, 11 Jul 2024 04:16:32 +0000
Message-ID: <326242.patch.d193304f62fc@nixpkgs.nixlore.dev>
In-Reply-To: <326242@nixpkgs.nixlore.dev>
References: <326242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326242/commits/d193304f62fcb9097720a5e1f8f14cf63edf8f91
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nodriver/default.nix       | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/nodriver/default.nix

diff --git a/pkgs/development/python-modules/nodriver/default.nix b/pkgs/development/python-modules/nodriver/default.nix
new file mode 100644
index 000000000000..77a28354203a
--- /dev/null
+++ b/pkgs/development/python-modules/nodriver/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  deprecated,
+  mss,
+  websockets,
+  setuptools,
+}:
+
+buildPythonPackage {
+  pname = "nodriver";
+  version = "0.34";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ultrafunkamsterdam";
+    repo = "nodriver";
+    rev = "082815916900450485bd14cf1c7a83593e51825d";
+    hash = "sha256-MaOCC7yVLDqkpk8YiTov9WZKlYhME2CXHIrllmU0yLg=";
+  };
+
+  disabled = pythonOlder "3.9";
+
+  dependencies = [
+    deprecated
+    mss
+    websockets
+  ];
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "nodriver" ];
+  # no tests in upstream
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/ultrafunkamsterdam/nodriver";
+    license = lib.licenses.agpl3Only;
+    description = "Web automation framework which can bypass bot detection";
+    longDescription = ''
+      Successor of Undetected-Chromedriver. Providing a blazing fast framework for web
+      automation, webscraping, bots and any other creative ideas which are normally
+      hindered by annoying anti bot systems like Captcha / CloudFlare / Imperva / hCaptcha
+    '';
+    maintainers = with lib.maintainers; [
+      liammurphy14
+      toasteruwu
+    ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0342015c5ae..249d20d57a45 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9077,6 +9077,8 @@ self: super: with self; {
 
   node-semver = callPackage ../development/python-modules/node-semver { };
 
+  nodriver = callPackage ../development/python-modules/nodriver { };
+
   noise = callPackage ../development/python-modules/noise { };
 
   noiseprotocol = callPackage ../development/python-modules/noiseprotocol { };
