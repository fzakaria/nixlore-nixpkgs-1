From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/74] symforce-sym: init at 0.12.0
Date: Fri, 30 May 2025 07:00:10 +0000
Message-ID: <412266.patch.fd3b0aeeb48c@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/fd3b0aeeb48c6213bac672d8633ec9aa316abc44
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.symforce's own setup.py declares a local-path dependency on
gen/python (a pre-generated numerical package checked into the symforce
monorepo itself, separate from the main symforce package) - package it as
its own standalone derivation from the same tag instead.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../python-modules/symforce-sym/default.nix   | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/symforce-sym/default.nix

diff --git a/pkgs/development/python-modules/symforce-sym/default.nix b/pkgs/development/python-modules/symforce-sym/default.nix
new file mode 100644
index 000000000000..50606c333cc9
--- /dev/null
+++ b/pkgs/development/python-modules/symforce-sym/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  numpy,
+  nix-update-script,
+}:
+
+# gen/python is symforce's own pre-generated numerical Python package
+# (checked into the symforce-org/symforce monorepo, not built fresh by
+# consumers), declared as a separate "symforce-sym" distribution that the
+# main symforce package depends on - packaged from the exact same pinned
+# tag symforce itself uses, so the two never drift apart.
+buildPythonPackage rec {
+  pname = "symforce-sym";
+  version = "0.12.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "symforce-org";
+    repo = "symforce";
+    tag = "v${version}";
+    hash = "sha256-mEIszv14bHY/kCafIcXmG1h4sXQXTwVf5HhObDtm/SI=";
+  };
+
+  sourceRoot = "${src.name}/gen/python";
+
+  # setuptools_scm's `root = "../.."` (relative to this subdirectory) expects
+  # the whole symforce checkout, which we didn't fetch here.
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [ numpy ];
+
+  # Bump in lockstep with python3Packages.symforce's own version - both are
+  # built from the same tag.
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Generated numerical Python package installed by SymForce";
+    homepage = "https://github.com/symforce-org/symforce/tree/main/gen/python";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e9061a667777..54eab69778c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20504,6 +20504,8 @@ self: super: with self; {
 
   symforce = callPackage ../development/python-modules/symforce { };
 
+  symforce-sym = callPackage ../development/python-modules/symforce-sym { };
+
   sympy = callPackage ../development/python-modules/sympy { };
 
   symspellpy = callPackage ../development/python-modules/symspellpy { };
