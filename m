From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.midea-local: init at 6.0.3
Date: Sun, 05 Jan 2025 18:31:34 +0000
Message-ID: <371213.patch.76b688c19333@nixpkgs.nixlore.dev>
In-Reply-To: <371213@nixpkgs.nixlore.dev>
References: <371213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371213/commits/76b688c193330b734c61824cecc591229a1798a8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/midea-local/default.nix    | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/midea-local/default.nix

diff --git a/pkgs/development/python-modules/midea-local/default.nix b/pkgs/development/python-modules/midea-local/default.nix
new file mode 100644
index 000000000000..faa7c1f5a745
--- /dev/null
+++ b/pkgs/development/python-modules/midea-local/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiofiles,
+  aiohttp,
+  colorlog,
+  commonregex,
+  defusedxml,
+  deprecated,
+  ifaddr,
+  pycryptodome,
+  platformdirs,
+}:
+
+buildPythonPackage rec {
+  pname = "midea-local";
+  version = "6.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "midea-lan";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-Q0ua0cIYfZ60RzrRNatx+a1nz1f51rR2D5IS5abXKME=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiofiles
+    aiohttp
+    colorlog
+    commonregex
+    defusedxml
+    deprecated
+    ifaddr
+    pycryptodome
+    platformdirs
+  ];
+
+  meta = with lib; {
+    description = " Control your Midea M-Smart appliances via local area network";
+    homepage = "https://github.com/midea-lan/midea-local";
+    changelog = "https://github.com/midea-lan/midea-local/releases/tag/v${version}";
+    maintainers = with maintainers; [ k900 ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 26d7552ac57c..3133a41b5a1f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8163,6 +8163,8 @@ self: super: with self; {
 
   midea-beautiful-air = callPackage ../development/python-modules/midea-beautiful-air { };
 
+  midea-local = callPackage ../development/python-modules/midea-local { };
+
   midiutil = callPackage ../development/python-modules/midiutil { };
 
   mido = callPackage ../development/python-modules/mido { };
