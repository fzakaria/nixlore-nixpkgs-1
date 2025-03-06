From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] added package isobiscuit to tools/virtualization
Date: Thu, 06 Mar 2025 09:52:41 +0000
Message-ID: <387549.patch.0329cd10bf93@nixpkgs.nixlore.dev>
In-Reply-To: <387549@nixpkgs.nixlore.dev>
References: <387549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387549/commits/0329cd10bf93422ba22112f3b6c3286131b61c1d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/isobiscuit/default.nix     | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/tools/virtualization/isobiscuit/default.nix

diff --git a/pkgs/tools/virtualization/isobiscuit/default.nix b/pkgs/tools/virtualization/isobiscuit/default.nix
new file mode 100644
index 000000000000..8df2127c64b4
--- /dev/null
+++ b/pkgs/tools/virtualization/isobiscuit/default.nix
@@ -0,0 +1,27 @@
+{ lib, buildPythonPackage, fetchPypi, python3Packages }:
+
+buildPythonPackage rec {
+  pname = "isobiscuit";
+  version = "0.8.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1mjd2zks63d16hdcpj1dn85p44vx9xd8b4zyalgzbn0nj82223wn";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    requests
+    grpcio
+    grpcio-tools
+    pyyaml
+    colorama
+    poetry-core
+
+  ];
+
+  meta = with lib; {
+    description = "IsoBiscuit is a tool for virtualization, where processes are running in biscuits.";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ TrollMii ];
+  };
+}
