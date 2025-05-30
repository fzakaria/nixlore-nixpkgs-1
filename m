From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/74] python3Packages.skymarshal: init at 0.12.0
Date: Fri, 30 May 2025 06:59:55 +0000
Message-ID: <412266.patch.4535469aa3e5@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/4535469aa3e54e2d4a68bd15982f01453f87d295
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

skymarshal (a fork of LCM's skymarshal) is vendored inside
symforce-org/symforce as third_party/skymarshal and used by symforce's
own build as a setup_requires-style build dependency, rather than
being a project with its own release cadence. Package it from the
exact same pinned tag symforce itself uses, so the two never drift
apart.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../python-modules/skymarshal/default.nix     | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/skymarshal/default.nix

diff --git a/pkgs/development/python-modules/skymarshal/default.nix b/pkgs/development/python-modules/skymarshal/default.nix
new file mode 100644
index 000000000000..d52fe870d202
--- /dev/null
+++ b/pkgs/development/python-modules/skymarshal/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  argh,
+  jinja2,
+  numpy,
+  ply,
+}:
+
+# Vendored inside symforce-org/symforce as third_party/skymarshal (a fork of
+# LCM's skymarshal, used by symforce's own build as a setup_requires-style
+# build dependency) rather than a project with its own release cadence;
+# packaged from the exact same pinned tag symforce itself uses, so the two
+# never drift apart.
+buildPythonPackage rec {
+  pname = "skymarshal";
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
+  sourceRoot = "${src.name}/third_party/skymarshal";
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
+  dependencies = [
+    argh
+    jinja2
+    numpy
+    ply
+  ];
+
+  meta = {
+    description = "Python implementation of marshalling for LCM messages (symforce's vendored fork)";
+    homepage = "https://github.com/symforce-org/symforce/tree/main/third_party/skymarshal";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d778f32203d9..5f7868df7182 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19358,6 +19358,8 @@ self: super: with self; {
 
   skyfield = callPackage ../development/python-modules/skyfield { };
 
+  skymarshal = callPackage ../development/python-modules/skymarshal { };
+
   skytemple-dtef = callPackage ../development/python-modules/skytemple-dtef { };
 
   skytemple-eventserver = callPackage ../development/python-modules/skytemple-eventserver { };
