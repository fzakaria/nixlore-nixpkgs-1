From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.strip-ansi: init at 0.1.1
Date: Fri, 21 Mar 2025 20:30:30 +0000
Message-ID: <391941.patch.a9004e14aaf0@nixpkgs.nixlore.dev>
In-Reply-To: <391941@nixpkgs.nixlore.dev>
References: <391941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391941/commits/a9004e14aaf0569301ace8e58cdf94c928d2e5a5
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pypi.org/project/strip-ansi/
77k monthly downloads: https://pypistats.org/packages/strip-ansi
---
 .../python-modules/strip-ansi/default.nix     | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/strip-ansi/default.nix

diff --git a/pkgs/development/python-modules/strip-ansi/default.nix b/pkgs/development/python-modules/strip-ansi/default.nix
new file mode 100644
index 000000000000..07c9c547cf5d
--- /dev/null
+++ b/pkgs/development/python-modules/strip-ansi/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchpatch,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "strip-ansi";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-XWDyOcyKN/3VK0PD5m6JPUW6BCMRXbWeyg0u74Owdyk=";
+  };
+
+  patches = [
+    # Replace `poetry` with `poetry-core`. Unreleased.
+    # See: https://github.com/NixOS/nixpkgs/issues/103325
+    (fetchpatch {
+      url = "https://github.com/gwennlbh/python-strip-ansi/commit/0ea9b418d5b21bd3d3b1b3b91fad7e66f25acb97.diff";
+      hash = "sha256-Pzlc7fx4kEmM8pezu+8K7z5oV44uq/rzeByqKxHVKx0=";
+    })
+  ];
+
+  build-system = [
+    poetry-core
+  ];
+
+  pythonImportsCheck = [
+    "strip_ansi"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Strip ANSI escape sequences from a string";
+    homepage = "https://pypi.org/project/strip-ansi";
+    # License is in the repository but not in PyPI metadata.
+    # See: https://github.com/gwennlbh/python-strip-ansi/blob/master/LICENSE
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers._9999years ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a2fbf6befdc7..6ab09a223353 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16100,6 +16100,8 @@ self: super: with self; {
 
   stringzilla = callPackage ../development/python-modules/stringzilla { };
 
+  strip-ansi = callPackage ../development/python-modules/strip-ansi { };
+
   stripe = callPackage ../development/python-modules/stripe { };
 
   striprtf = callPackage ../development/python-modules/striprtf { };
