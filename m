From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htgettoken: init at 2.0
Date: Mon, 16 Sep 2024 18:14:09 +0000
Message-ID: <342364.patch.c736d697e461@nixpkgs.nixlore.dev>
In-Reply-To: <342364@nixpkgs.nixlore.dev>
References: <342364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342364/commits/c736d697e4612510e8aaa7f267f5e37fee1066d4
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htgettoken/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ht/htgettoken/package.nix

diff --git a/pkgs/by-name/ht/htgettoken/package.nix b/pkgs/by-name/ht/htgettoken/package.nix
new file mode 100644
index 000000000000..30d34adeb231
--- /dev/null
+++ b/pkgs/by-name/ht/htgettoken/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  makeWrapper,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "htgettoken";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "fermitools";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-yHUD8UaRNclALKKToFNzC49w5jivabXBt28xi6/u0Ow=";
+  };
+
+  nativeBuildInputs = with python3.pkgs; [
+    setuptools
+    makeWrapper
+  ];
+
+  postInstall = with python3.pkgs; ''
+    wrapProgram $out/bin/htgettoken \
+      --set PYTHONPATH "${
+        makePythonPath [
+          gssapi
+          paramiko
+          urllib3
+        ]
+      }"
+  '';
+
+  meta = with lib; {
+    description = "Gets OIDC authentication tokens for High Throughput Computing via a Hashicorp vault server ";
+    license = licenses.bsd3;
+    homepage = "https://github.com/fermitools/htgettoken";
+    maintainers = with maintainers; [ veprbl ];
+  };
+}
