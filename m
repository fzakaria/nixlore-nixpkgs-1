From: "Andrei Lapshin" <alapshin@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beanprice: init at 20240619
Date: Tue, 09 Jul 2024 17:50:51 +0000
Message-ID: <325901.patch.24aabe7a1560@nixpkgs.nixlore.dev>
In-Reply-To: <325901@nixpkgs.nixlore.dev>
References: <325901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325901/commits/24aabe7a1560faf7766c2b545efeab612d9ba881
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With release of beancount 3.0 beanprice was moved to a separate project.
---
 pkgs/by-name/be/beanprice/package.nix | 47 +++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/be/beanprice/package.nix

diff --git a/pkgs/by-name/be/beanprice/package.nix b/pkgs/by-name/be/beanprice/package.nix
new file mode 100644
index 000000000000..0b7ba5c1e089
--- /dev/null
+++ b/pkgs/by-name/be/beanprice/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "beanprice";
+  version = "1.2.1-unstable-2024-06-19";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "beancount";
+    repo = "beanprice";
+    rev = "e894c9182f4d16f9a46ccb87bdaeca1a7dede040";
+    hash = "sha256-l96W77gldE06Za8fj84LADGCqlYeWlHKvWQO+oLy1gI=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    beancount
+    python-dateutil
+    regex
+    requests
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    click
+    pytestCheckHook
+    regex
+  ];
+
+  pythonImportsCheck = [ "beancount" ];
+
+  meta = {
+    homepage = "https://github.com/beancount/beanprice";
+    description = "Price quotes fetcher for Beancount";
+    longDescription = ''
+      A script to fetch market data prices from various sources on the internet
+      and render them for plain text accounting price syntax (and Beancount).
+    '';
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ alapshin ];
+    mainProgram = "bean-price";
+  };
+}
