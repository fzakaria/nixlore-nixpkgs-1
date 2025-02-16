From: "Jo-Blade" <bladeur13@free.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.helium: init at 5.1.1
Date: Sun, 16 Feb 2025 16:07:45 +0000
Message-ID: <382605.patch.cee7d95f1f29@nixpkgs.nixlore.dev>
In-Reply-To: <382605@nixpkgs.nixlore.dev>
References: <382605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382605/commits/cee7d95f1f2929fb934a92b3c1a1d947120132e5
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/helium/default.nix         | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/helium/default.nix

diff --git a/pkgs/development/python-modules/helium/default.nix b/pkgs/development/python-modules/helium/default.nix
new file mode 100644
index 000000000000..4d70cc8e4b8d
--- /dev/null
+++ b/pkgs/development/python-modules/helium/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+buildPythonPackage rec {
+  pname = "helium";
+  version = "5.1.1";
+
+  src = fetchFromGitHub {
+    owner = "mherrmann";
+    repo = "helium";
+    tag = "v${version}";
+    hash = "sha256-6RvHlcOhO9vnT7QF1Zl/R23ZdY6fSa63wwyRwSXS8J8=";
+  };
+
+  dependencies = [
+    python3Packages.selenium
+  ];
+
+  pythonImportsCheck = [ "helium" ];
+
+  meta = {
+    description = "Lighter web automation with Python";
+    homepage = "https://github.com/mherrmann/helium";
+    changelog = "https://github.com/mherrmann/helium/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.joblade
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dddf89675f97..cbbfdb7d50b9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5900,6 +5900,8 @@ self: super: with self; {
 
   hebg = callPackage ../development/python-modules/hebg { };
 
+  helium = callPackage ../development/python-modules/helium { };
+
   help2man = callPackage ../development/python-modules/help2man { };
 
   helpdev = callPackage ../development/python-modules/helpdev { };
