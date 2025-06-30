From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] grayskull: init at 2.9.1
Date: Mon, 30 Jun 2025 17:48:11 +0000
Message-ID: <421301.patch.6a1a115f2119@nixpkgs.nixlore.dev>
In-Reply-To: <421301@nixpkgs.nixlore.dev>
References: <421301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421301/commits/6a1a115f2119f19e3fb46e607429146beabc40f5
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayskull/package.nix | 64 +++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/gr/grayskull/package.nix

diff --git a/pkgs/by-name/gr/grayskull/package.nix b/pkgs/by-name/gr/grayskull/package.nix
new file mode 100644
index 000000000000..092f0fcdae71
--- /dev/null
+++ b/pkgs/by-name/gr/grayskull/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonApplication ? python3Packages.buildPythonApplication,
+  fetchFromGitHub,
+  setuptools ? python3Packages.setuptools,
+  setuptools-scm ? python3Packages.setuptools-scm,
+  beautifulsoup4 ? python3Packages.beautifulsoup4,
+  colorama ? python3Packages.colorama,
+  conda-souschef ? python3Packages.conda-souschef,
+  pip ? python3Packages.pip,
+  pkginfo ? python3Packages.pkginfo,
+  progressbar2 ? python3Packages.progressbar2,
+  rapidfuzz ? python3Packages.rapidfuzz,
+  requests ? python3Packages.requests,
+  ruamel-yaml ? python3Packages.ruamel-yaml,
+  ruamel-yaml-jinja2 ? python3Packages.ruamel-yaml-jinja2,
+  stdlib-list ? python3Packages.stdlib-list,
+  tomli-w ? python3Packages.tomli-w,
+  nix-update-script,
+
+  python3Packages,
+}:
+
+buildPythonApplication rec {
+  pname = "grayskull";
+  version = "2.9.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "conda";
+    repo = "grayskull";
+    tag = "v${version}";
+    hash = "sha256-94lt8WgOtossAxAbx+hRxR+o8D12LmetCi6RbH18R64=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+  dependencies = [
+    beautifulsoup4
+    colorama
+    conda-souschef
+    pip
+    pkginfo
+    progressbar2
+    rapidfuzz
+    requests
+    ruamel-yaml
+    ruamel-yaml-jinja2
+    stdlib-list
+    tomli-w
+  ];
+
+  passthru.update-script = nix-update-script { };
+
+  meta = {
+    description = "Recipe generator for Conda";
+    homepage = "https://conda.github.io/grayskull/";
+    mainProgram = "grayskull";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
