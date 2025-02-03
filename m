From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.rumps: init at unstable-2025-02-02
Date: Mon, 03 Feb 2025 01:33:10 +0000
Message-ID: <378992.patch.f4305e605c8a@nixpkgs.nixlore.dev>
In-Reply-To: <378992@nixpkgs.nixlore.dev>
References: <378992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378992/commits/f4305e605c8a4cd812907ab96944a9eafd9d4c3b
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rumps/default.nix          | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/rumps/default.nix

diff --git a/pkgs/development/python-modules/rumps/default.nix b/pkgs/development/python-modules/rumps/default.nix
new file mode 100644
index 000000000000..1fb1729de358
--- /dev/null
+++ b/pkgs/development/python-modules/rumps/default.nix
@@ -0,0 +1,33 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pyobjc-framework-Cocoa,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "rumps";
+  version = "unstable-2025-02-02";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jaredks";
+    repo = "rumps";
+    rev = "8730e7cff5768dfabecff478c0d5e3688862c1c6";
+    hash = "sha256-oNJBpRaCGyOKCgBueRx4YhpNW1OnbIEWEEvlGfyoxUA=";
+  };
+
+  build-system = [ setuptools ];
+  dependencies = [ pyobjc-framework-Cocoa ];
+
+  pythonImportsCheck = [ "rumps" ];
+
+  meta = with lib; {
+    description = "Ridiculously Uncomplicated macOS Python Statusbar apps";
+    homepage = "https://github.com/jaredks/rumps";
+    license = licenses.bsd2;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ samuela ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a103822397d9..def1f363f644 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14441,6 +14441,8 @@ self: super: with self; {
 
   rules = callPackage ../development/python-modules/rules { };
 
+  rumps = callPackage ../development/python-modules/rumps { };
+
   runs = callPackage ../development/python-modules/runs { };
 
   runstats = callPackage ../development/python-modules/runstats { };
