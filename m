From: "Rajas Paranjpe" <52586855+ChocolateLoverRaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] easyeda2kicad: init at 0.8.0
Date: Fri, 18 Oct 2024 00:14:12 +0000
Message-ID: <349429.patch.eee259d67086@nixpkgs.nixlore.dev>
In-Reply-To: <349429@nixpkgs.nixlore.dev>
References: <349429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349429/commits/eee259d6708675a55fa73eaae9c8cdd0bfa765c0
X-GitHub-Login: ChocolateLoverRaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyeda2kicad/package.nix | 29 +++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ea/easyeda2kicad/package.nix

diff --git a/pkgs/by-name/ea/easyeda2kicad/package.nix b/pkgs/by-name/ea/easyeda2kicad/package.nix
new file mode 100644
index 000000000000..9cfbe3b116cc
--- /dev/null
+++ b/pkgs/by-name/ea/easyeda2kicad/package.nix
@@ -0,0 +1,29 @@
+{
+  python3Packages,
+  lib,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "easyeda2kicad";
+  version = "0.8.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-p4G+bRB29uBohqQpI3PrkwyZId5McJ1t2Ru26hBPSks=";
+  };
+
+  dependencies = with python3Packages; [
+    setuptools
+    pydantic
+    requests
+  ];
+
+  meta = with lib; {
+    description = "Convert any LCSC components (including EasyEDA) to KiCad library";
+    homepage = "https://github.com/uPesy/easyeda2kicad.py";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ ChocolateLoverRaj ];
+    mainProgram = "easyeda2kicad";
+  };
+}
