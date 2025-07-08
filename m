From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certmitm: init at 0-unstable-2025-05-14
Date: Tue, 08 Jul 2025 13:14:02 +0000
Message-ID: <423474.patch.6a34c8cfcb6a@nixpkgs.nixlore.dev>
In-Reply-To: <423474@nixpkgs.nixlore.dev>
References: <423474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423474/commits/6a34c8cfcb6a6f83400f376134cbbbae5ca0ad0d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool for testing for certificate validation vulnerabilities of
TLS connections

https://github.com/aapooksman/certmitm
---
 pkgs/by-name/ce/certmitm/package.nix | 45 ++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ce/certmitm/package.nix

diff --git a/pkgs/by-name/ce/certmitm/package.nix b/pkgs/by-name/ce/certmitm/package.nix
new file mode 100644
index 000000000000..0b754cc54c11
--- /dev/null
+++ b/pkgs/by-name/ce/certmitm/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "certmitm";
+  version = "0-unstable-2025-05-14";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "aapooksman";
+    repo = "certmitm";
+    rev = "f04c91a1ba231762ec126487f593f9b4d33f4ec2";
+    hash = "sha256-i4DnOyn56lA63hI40uxtXX8dzMa29BPQQHWKFdVjVlM=";
+  };
+
+  dependencies = with python3.pkgs; [
+    dpkt
+    pyopenssl
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -vD certmitm.py $out/bin/certmitm
+    install -vd $out/${python3.sitePackages}/
+    cp -R certmitm $out/${python3.sitePackages}
+
+    runHook postInstall
+  '';
+
+  # Project has not tests
+  doCheck = false;
+
+  meta = {
+    description = "Tool for testing for certificate validation vulnerabilities of TLS connections";
+    homepage = "https://github.com/aapooksman/certmitm";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "certmitm";
+    platforms = lib.platforms.all;
+  };
+}
