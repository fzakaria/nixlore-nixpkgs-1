From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pretix.plugins.servicefees: init at 1.13.1
Date: Thu, 27 Mar 2025 05:07:57 +0000
Message-ID: <393608.patch.0001116074cc@nixpkgs.nixlore.dev>
In-Reply-To: <393608@nixpkgs.nixlore.dev>
References: <393608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393608/commits/0001116074cc3ccbc30583e945edc0196be82a4a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/pretix/plugins/servicefees/package.nix | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/pr/pretix/plugins/servicefees/package.nix

diff --git a/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix b/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix
new file mode 100644
index 000000000000..918b41d57dba
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  django,
+  pretix-plugin-build,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pretix-servicefees";
+  version = "1.13.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pretix";
+    repo = "pretix-servicefees";
+    tag = "v${version}";
+    hash = "sha256-oZXJd7Pj9dPfSZ1FqTxT6FlNA8cJDWIPPLS8nN+l7ZM=";
+  };
+
+  build-system = [
+    django
+    pretix-plugin-build
+    setuptools
+  ];
+
+  postBuild = ''
+    make
+  '';
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [ "pretix_servicefees" ];
+
+  meta = with lib; {
+    description = "Allows to charge a flat fee on all orders";
+    homepage = "https://github.com/pretix/pretix-servicefees";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
