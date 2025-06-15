From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] pynipap: init at 0.32.7
Date: Sun, 15 Jun 2025 22:30:04 +0000
Message-ID: <417076.patch.8071d341875c@nixpkgs.nixlore.dev>
In-Reply-To: <417076@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076/commits/8071d341875c47d1eeb5d8cd08600a2fdd98373a
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pynipap/default.nix        | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynipap/default.nix

diff --git a/pkgs/development/python-modules/pynipap/default.nix b/pkgs/development/python-modules/pynipap/default.nix
new file mode 100644
index 000000000000..ee263f83210e
--- /dev/null
+++ b/pkgs/development/python-modules/pynipap/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  nipap,
+
+  # build deps
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pynipap";
+  pyproject = true;
+
+  inherit (nipap) version src;
+
+  sourceRoot = "${src.name}/pynipap";
+
+  build-system = [
+    setuptools
+  ];
+
+  doCheck = false; # tests require nose, /etc/nipap/nipap.conf and a running nipapd
+
+  meta = {
+    description = "Python client library for Neat IP Address Planner";
+    longDescription = ''
+      NIPAP is the best open source IPAM in the known universe,
+      challenging classical IP address management (IPAM) systems in many areas.
+    '';
+    homepage = "https://github.com/SpriteLink/NIPAP";
+    changelog = "https://github.com/SpriteLink/NIPAP/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      lukegb
+    ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ecf0477f3785..ccc4b1e63ea6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13141,6 +13141,8 @@ self: super: with self; {
 
   pynina = callPackage ../development/python-modules/pynina { };
 
+  pynipap = callPackage ../development/python-modules/pynipap { };
+
   pynisher = callPackage ../development/python-modules/pynisher { };
 
   pynitrokey = callPackage ../development/python-modules/pynitrokey { };
