From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pretalx.plugins.zammad: init at 2025.0.1
Date: Wed, 25 Jun 2025 16:24:59 +0000
Message-ID: <419952.patch.43cd1828d4fe@nixpkgs.nixlore.dev>
In-Reply-To: <419952@nixpkgs.nixlore.dev>
References: <419952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419952/commits/43cd1828d4fe99455d2c3d26895b8355b56af288
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plugin to link Zammad tickets to Pretalx speakers.
---
 pkgs/by-name/pr/pretalx/plugins/zammad.nix | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/pr/pretalx/plugins/zammad.nix

diff --git a/pkgs/by-name/pr/pretalx/plugins/zammad.nix b/pkgs/by-name/pr/pretalx/plugins/zammad.nix
new file mode 100644
index 000000000000..72f7ff9e6c4c
--- /dev/null
+++ b/pkgs/by-name/pr/pretalx/plugins/zammad.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  zammad-py,
+}:
+
+buildPythonPackage rec {
+  pname = "pretalx-zammad";
+  version = "2025.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "badbadc0ffee";
+    repo = "pretalx-zammad";
+    tag = "v${version}";
+    hash = "sha256-YIKZO04vaKPGhUrTFiE4F+KjuBrYm0KsxUua5+Hm7gg=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    zammad-py
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [
+    "pretalx_zammad"
+  ];
+
+  meta = {
+    description = "Pretalx plugin for Zammad issue tracker";
+    homepage = "https://github.com/badbadc0ffee/pretalx-zammad";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
