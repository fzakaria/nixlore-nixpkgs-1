From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.certstream: init at 1.12
Date: Fri, 18 Apr 2025 17:08:25 +0000
Message-ID: <399798.patch.5a189ce04b1d@nixpkgs.nixlore.dev>
In-Reply-To: <399798@nixpkgs.nixlore.dev>
References: <399798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399798/commits/5a189ce04b1d3c21aa841f0b5bb950e0f824b83e
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/certstream/default.nix     | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/certstream/default.nix

diff --git a/pkgs/development/python-modules/certstream/default.nix b/pkgs/development/python-modules/certstream/default.nix
new file mode 100644
index 000000000000..2e1cfe0458f8
--- /dev/null
+++ b/pkgs/development/python-modules/certstream/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  termcolor,
+  websocket-client,
+}:
+
+buildPythonPackage rec {
+  pname = "certstream";
+  version = "1.12";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-5pLWXqlEel22zRRsWWmvZDTt2HFj/gsQCWK7XX0iPds=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    termcolor
+    websocket-client
+  ];
+
+  pythonImportsCheck = [
+    "certstream"
+  ];
+
+  meta = {
+    description = "CertStream is a library for receiving certificate transparency list updates in real time";
+    homepage = "https://pypi.org/project/certstream/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ x123 ];
+  };
+}
