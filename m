From: "ProggerX" <88623613+ProggerX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rexi-bin: init at 1.2.0
Date: Mon, 24 Mar 2025 12:08:57 +0000
Message-ID: <392696.patch.0231145233e4@nixpkgs.nixlore.dev>
In-Reply-To: <392696@nixpkgs.nixlore.dev>
References: <392696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392696/commits/0231145233e45d2de16a5df8a91a0ec471f41880
X-GitHub-Login: ProggerX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rexi-bin/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/re/rexi-bin/package.nix

diff --git a/pkgs/by-name/re/rexi-bin/package.nix b/pkgs/by-name/re/rexi-bin/package.nix
new file mode 100644
index 000000000000..b4b7cc6f3558
--- /dev/null
+++ b/pkgs/by-name/re/rexi-bin/package.nix
@@ -0,0 +1,34 @@
+{
+  fetchPypi,
+  python3Packages,
+  lib,
+}:
+let
+in
+python3Packages.buildPythonPackage rec {
+  pname = "rexi-bin";
+  version = "1.2.0";
+  format = "wheel";
+
+  propagatedBuildInputs = with python3Packages; [
+    typer
+    textual
+    colorama
+  ];
+
+  src = fetchPypi rec {
+    inherit version format;
+    pname = "rexi";
+    python = "py3";
+    dist = python;
+    sha256 = "sha256-W2f5/qwQ3jbofxqoNgBN57zrH9d9CRt2KJcF0PWjLX4=";
+  };
+
+  meta = with lib; {
+    description = "User-friendly terminal UI to interactively work with regular expressions.";
+    homepage = "https://github.com/royreznik/rexi";
+    license = licenses.mit;
+    maintainers = [ ];
+    mainProgram = "rexi";
+  };
+}
