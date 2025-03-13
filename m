From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sixel: init at 0.2.0
Date: Thu, 13 Mar 2025 14:37:52 +0000
Message-ID: <389520.patch.854860f78170@nixpkgs.nixlore.dev>
In-Reply-To: <389520@nixpkgs.nixlore.dev>
References: <389520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389520/commits/854860f78170692b18e9711c729eab40fff00086
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Practically unmodified from nix-init
---
 .../python-modules/sixel/default.nix          | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/sixel/default.nix

diff --git a/pkgs/development/python-modules/sixel/default.nix b/pkgs/development/python-modules/sixel/default.nix
new file mode 100644
index 000000000000..fe114a76ad77
--- /dev/null
+++ b/pkgs/development/python-modules/sixel/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pillow,
+}:
+
+buildPythonPackage rec {
+  pname = "python-sixel";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "lubosz";
+    repo = "python-sixel";
+    tag = version;
+    hash = "sha256-ALNdwuZIMS2oWO42LpjgIpAxcQh4Gk35nCwenINLQ64=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    pillow
+  ];
+
+  pythonImportsCheck = [
+    "sixel"
+  ];
+
+  meta = {
+    description = "Display images in the terminal";
+    homepage = "https://github.com/lubosz/python-sixel";
+    changelog = "https://github.com/lubosz/python-sixel/releases/tag/${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ atemu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5a47f3047506..020e9c63a736 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15257,6 +15257,8 @@ self: super: with self; {
 
   six = callPackage ../development/python-modules/six { };
 
+  sixel = callPackage ../development/python-modules/sixel { };
+
   sjcl = callPackage ../development/python-modules/sjcl { };
 
   skein = callPackage ../development/python-modules/skein { };
