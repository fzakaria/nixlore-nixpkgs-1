From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] websploit: move to pkgs/by-name
Date: Wed, 17 Jan 2024 09:59:20 +0000
Message-ID: <281494.patch.0b44e534a38f@nixpkgs.nixlore.dev>
In-Reply-To: <281494@nixpkgs.nixlore.dev>
References: <281494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281494/commits/0b44e534a38f6ef294740ae6d925f320ef4e6dc7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/websploit/package.nix     | 42 +++++++++++++++++++++++
 pkgs/tools/security/websploit/default.nix | 42 -----------------------
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 42 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/we/websploit/package.nix
 delete mode 100644 pkgs/tools/security/websploit/default.nix

diff --git a/pkgs/by-name/we/websploit/package.nix b/pkgs/by-name/we/websploit/package.nix
new file mode 100644
index 000000000000..71bde35175b2
--- /dev/null
+++ b/pkgs/by-name/we/websploit/package.nix
@@ -0,0 +1,42 @@
+{ lib
+, fetchFromGitHub
+, python3
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "websploit";
+  version = "4.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "f4rih";
+    repo = "websploit";
+    rev = "refs/tags/${version}";
+    sha256 = "LpDfJmH2FbL37Fk86CAC/bxFqM035DBN6c6FPfGpaIw=";
+  };
+
+  nativeBuildInputs = with python3.pkgs; [
+    setuptools
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    requests
+    scapy
+  ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "websploit"
+  ];
+
+  meta = with lib; {
+    description = "A high level MITM framework";
+    homepage = "https://github.com/f4rih/websploit";
+    changelog = "https://github.com/f4rih/websploit/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ emilytrau ];
+    mainProgram = "websploit";
+  };
+}
diff --git a/pkgs/tools/security/websploit/default.nix b/pkgs/tools/security/websploit/default.nix
deleted file mode 100644
index 71bde35175b2..000000000000
--- a/pkgs/tools/security/websploit/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib
-, fetchFromGitHub
-, python3
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "websploit";
-  version = "4.0.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "f4rih";
-    repo = "websploit";
-    rev = "refs/tags/${version}";
-    sha256 = "LpDfJmH2FbL37Fk86CAC/bxFqM035DBN6c6FPfGpaIw=";
-  };
-
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    requests
-    scapy
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "websploit"
-  ];
-
-  meta = with lib; {
-    description = "A high level MITM framework";
-    homepage = "https://github.com/f4rih/websploit";
-    changelog = "https://github.com/f4rih/websploit/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ emilytrau ];
-    mainProgram = "websploit";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56588b7bef47..ec87980dd1d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36362,8 +36362,6 @@ with pkgs;
     stdenv = if stdenv.cc.isClang then gccStdenv else stdenv;
   };
 
-  websploit = callPackage ../tools/security/websploit { };
-
   webssh = with python3Packages; toPythonApplication webssh;
 
   webtorrent_desktop = callPackage ../applications/video/webtorrent_desktop {
