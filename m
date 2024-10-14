From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dnsdiag: init at 2.5.0
Date: Mon, 14 Oct 2024 18:09:31 +0000
Message-ID: <348593.patch.a6ce630fd796@nixpkgs.nixlore.dev>
In-Reply-To: <348593@nixpkgs.nixlore.dev>
References: <348593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348593/commits/a6ce630fd796bcff08bfbc166a5c96a154d36dd0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DNS Measurement, Troubleshooting and Security Auditing Toolset

https://github.com/farrokhi/dnsdiag
---
 pkgs/by-name/dn/dnsdiag/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/dn/dnsdiag/package.nix

diff --git a/pkgs/by-name/dn/dnsdiag/package.nix b/pkgs/by-name/dn/dnsdiag/package.nix
new file mode 100644
index 000000000000..013d7a75259f
--- /dev/null
+++ b/pkgs/by-name/dn/dnsdiag/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "dnsdiag";
+  version = "2.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "farrokhi";
+    repo = "dnsdiag";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-qUbHwbLPDyy24GNu3dDJQKV3B71q1ODNMyRFIWwyRuo=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    cryptography
+    cymruwhois
+    dnspython
+    h2
+    httpx
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  meta = {
+    description = "DNS Measurement, Troubleshooting and Security Auditing Toolset";
+    homepage = "https://github.com/farrokhi/dnsdiag";
+    changelog = "https://github.com/farrokhi/dnsdiag/releases/tag/v${version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "dnsdiag";
+  };
+}
