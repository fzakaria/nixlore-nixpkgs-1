From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.tt-tools-common: init at 1.4.25
Date: Wed, 02 Jul 2025 05:55:22 +0000
Message-ID: <421689.patch.b44db68d42d5@nixpkgs.nixlore.dev>
In-Reply-To: <421689@nixpkgs.nixlore.dev>
References: <421689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421689/commits/b44db68d42d572284b76f4d2dfec7b59db95b813
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tt-tools-common/default.nix               | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/tt-tools-common/default.nix

diff --git a/pkgs/development/python-modules/tt-tools-common/default.nix b/pkgs/development/python-modules/tt-tools-common/default.nix
new file mode 100644
index 000000000000..a6e69f9bc319
--- /dev/null
+++ b/pkgs/development/python-modules/tt-tools-common/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchpatch,
+  fetchFromGitHub,
+  setuptools,
+  distro,
+  elasticsearch,
+  psutil,
+  pyyaml,
+  rich,
+  textual,
+  requests,
+  tqdm,
+  pydantic,
+}:
+buildPythonPackage rec {
+  pname = "tt-tools-common";
+  version = "1.4.25";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tenstorrent";
+    repo = "tt-tools-common";
+    tag = "v${version}";
+    hash = "sha256-phal8KxfQqsGAIcKQTlSPZB04J158jZYlyamZr45vdU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    distro
+    elasticsearch
+    psutil
+    pyyaml
+    rich
+    textual
+    requests
+    tqdm
+    pydantic
+  ];
+
+  meta = {
+    description = "Helper library for common utilities shared across Tentorrent tools";
+    homepage = "https://github.com/tenstorrent/tt-tools-common";
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    license = with lib.licenses; [ asl20 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4b8d592316a9..cd3fa40bea1b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18499,6 +18499,8 @@ self: super: with self; {
 
   tsplib95 = callPackage ../development/python-modules/tsplib95 { };
 
+  tt-tools-common = callPackage ../development/python-modules/tt-tools-common { };
+
   ttach = callPackage ../development/python-modules/ttach { };
 
   ttfautohint-py = callPackage ../development/python-modules/ttfautohint-py { };
