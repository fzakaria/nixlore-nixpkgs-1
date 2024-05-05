From: "Julius Rickert" <git@juliusrickert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pytr: init at 0.1.9-unstable-2024-04-01
Date: Sun, 05 May 2024 18:25:37 +0000
Message-ID: <309342.patch.cb24fd26dd1d@nixpkgs.nixlore.dev>
In-Reply-To: <309342@nixpkgs.nixlore.dev>
References: <309342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309342/commits/cb24fd26dd1df7631c439838e3ee0507e1bd74b1
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pytr/package.nix | 36 ++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/py/pytr/package.nix

diff --git a/pkgs/by-name/py/pytr/package.nix b/pkgs/by-name/py/pytr/package.nix
new file mode 100644
index 000000000000..b729cd98c866
--- /dev/null
+++ b/pkgs/by-name/py/pytr/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, python3Packages
+, fetchFromGitHub
+}:
+python3Packages.buildPythonApplication {
+  pname = "pytr";
+  version = "0.1.9-unstable-2024-04-01";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "marzzzello";
+    repo = "pytr";
+    rev = "843ba364fb61116effe230a5a65a4116e03e1f34";
+    hash = "sha256-GQHNk1BaJLLse8eEELwzgJ/c7f1cpbYJFIkWSaT2yhU=";
+  };
+
+  dependencies = with python3Packages; [
+    certifi
+    coloredlogs
+    ecdsa
+    packaging
+    pathvalidate
+    pygments
+    requests-futures
+    shtab
+    websockets
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/marzzzello/pytr";
+    description = "Use Trade Republic in terminal and mass download all documents";
+    maintainers = with maintainers; [ juliusrickert ];
+    platforms = with platforms; linux ++ darwin;
+  };
+}
+
