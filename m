From: "ForgottenBeast" <fb@devnull>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onionprobe: init at 1.4.0
Date: Fri, 20 Jun 2025 07:51:16 +0000
Message-ID: <418360.patch.3326b5ccce30@nixpkgs.nixlore.dev>
In-Reply-To: <418360@nixpkgs.nixlore.dev>
References: <418360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418360/commits/3326b5ccce304d02dbfecfc1f14f27662b26591a
X-GitHub-Login: ForgottenBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the onionprobe tool from the torproject for onion service monitoring
---
 pkgs/by-name/on/onionprobe/package.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/on/onionprobe/package.nix

diff --git a/pkgs/by-name/on/onionprobe/package.nix b/pkgs/by-name/on/onionprobe/package.nix
new file mode 100644
index 000000000000..9481ac247586
--- /dev/null
+++ b/pkgs/by-name/on/onionprobe/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "onionprobe";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-rjExMm1mkoeRiv+aNuC6Ieo0/X5sbsjuSiAHcnQxjFo=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    requests
+    stem
+    prometheus-client
+    pyyaml
+    pysocks
+    cryptography
+  ];
+
+  meta = {
+    description = "Tooling for onion service monitoring";
+    homepage = "https://onionservices.torproject.org/apps/web/onionprobe/";
+    changelog = "https://gitlab.torproject.org/tpo/onion-services/onionprobe/-/blob/${version}/docs/changelog.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.ForgottenBeast ];
+    mainProgram = "onionprobe";
+  };
+}
