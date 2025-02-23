From: "Jason Odoom" <jasonodoom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.platformio: init at 6.1.17
Date: Sun, 23 Feb 2025 04:34:21 +0000
Message-ID: <384437.patch.b7594a496d40@nixpkgs.nixlore.dev>
In-Reply-To: <384437@nixpkgs.nixlore.dev>
References: <384437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384437/commits/b7594a496d4088c0503fb5c3367a200371556308
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../platformio-core/default.nix               | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/platformio-core/default.nix

diff --git a/pkgs/development/python-modules/platformio-core/default.nix b/pkgs/development/python-modules/platformio-core/default.nix
new file mode 100644
index 000000000000..3cd6ea7b4728
--- /dev/null
+++ b/pkgs/development/python-modules/platformio-core/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  bottle,
+  click,
+  colorama,
+  pyelftools,
+  pyserial,
+  python-dateutil,
+  requests,
+  semantic-version,
+  tabulate,
+  urllib3,
+}:
+
+buildPythonPackage rec {
+  pname = "platformio";
+  version = "6.1.17";
+
+  src = fetchFromGitHub {
+    owner = "platformio";
+    repo = "platformio-core";
+    tag = "v${version}";
+    hash = "sha256-01l39HXVm5Zu1uNQyrNxYx7Mk7kjzM329P/YC97kgjU=";
+    fetchSubmodules = true;
+  };
+
+  pyproject = true;
+  build-system = [ setuptools ];
+  nativeBuildInputs = [
+    wheel
+  ];
+
+  dependencies = [
+    bottle
+    click
+    colorama
+    pyelftools
+    pyserial
+    python-dateutil
+    requests
+    semantic-version
+    tabulate
+    urllib3
+  ];
+
+  pythonImportsCheck = [
+    "platformio"
+  ];
+
+  meta = {
+    homepage = "https://github.com/platformio/platformio-core";
+    description = "Open source ecosystem for IoT development (CLI manager for embedded boards)";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jasonodoom ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 402446041f29..d0c9aef35fdf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11066,6 +11066,8 @@ self: super: with self; {
 
   platformdirs = callPackage ../development/python-modules/platformdirs { };
 
+  platformio = callPackage ../development/python-modules/platformio-core { };
+
   playsound = callPackage ../development/python-modules/playsound { };
 
   plexapi = callPackage ../development/python-modules/plexapi { };
