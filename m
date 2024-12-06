From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsvalidator: init at 0.1-unstable-2023-01-17
Date: Fri, 06 Dec 2024 21:11:01 +0000
Message-ID: <362574.patch.100f49fed468@nixpkgs.nixlore.dev>
In-Reply-To: <362574@nixpkgs.nixlore.dev>
References: <362574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362574/commits/100f49fed46889beff47c2ab698d7f8f096d0a2e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to maintain a list of IPv4 DNS servers

https://github.com/vortexau/dnsvalidator
---
 pkgs/by-name/dn/dnsvalidator/package.nix | 48 ++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/dn/dnsvalidator/package.nix

diff --git a/pkgs/by-name/dn/dnsvalidator/package.nix b/pkgs/by-name/dn/dnsvalidator/package.nix
new file mode 100644
index 000000000000..34077e9f1d26
--- /dev/null
+++ b/pkgs/by-name/dn/dnsvalidator/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "dnsvalidator";
+  version = "0.1-unstable-2023-01-17";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "vortexau";
+    repo = "dnsvalidator";
+    # https://github.com/vortexau/dnsvalidator/issues/21
+    rev = "146c9b0e24d806b25697fbb541bf9f19a3086d41";
+    hash = "sha256-8pbBEtkiaGYp5ekkA1UUZ+5DX/iarxKdpQn5hM3cmvA=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "'pytest-runner'" ""
+  '';
+
+  pythonRemoveDeps = [ "ipaddress" ];
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    colorclass
+    dnspython
+    netaddr
+    requests
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "dnsvalidator" ];
+
+  meta = {
+    description = "Tool to maintain a list of IPv4 DNS servers";
+    homepage = "https://github.com/vortexau/dnsvalidator";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "dnsvalidator";
+  };
+}
