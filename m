From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cffconvert: init at 2.0.0
Date: Tue, 28 Nov 2023 14:41:47 +0000
Message-ID: <270654.patch.d1f171150037@nixpkgs.nixlore.dev>
In-Reply-To: <270654@nixpkgs.nixlore.dev>
References: <270654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270654/commits/d1f171150037bb1f953cc79e9f9230d10e079882
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cffconvert/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/cf/cffconvert/package.nix

diff --git a/pkgs/by-name/cf/cffconvert/package.nix b/pkgs/by-name/cf/cffconvert/package.nix
new file mode 100644
index 000000000000..12777b42f902
--- /dev/null
+++ b/pkgs/by-name/cf/cffconvert/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "cffconvert";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "citation-file-format";
+    repo = "cffconvert";
+    rev = version;
+    hash = "sha256-DpnJRqveHsq3HgC0fXtZuL6SYO5nhJRaOTbaSwmEoVU=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  propagatedBuildInputs = [
+    python3.pkgs.click
+    python3.pkgs.requests
+    python3.pkgs.ruamel-yaml
+    python3.pkgs.pykwalify
+    python3.pkgs.jsonschema
+  ];
+
+  pythonImportsCheck = [ "cffconvert" ];
+
+  meta = with lib; {
+    description = "Command line program to validate and convert CITATION.cff files";
+    homepage = "https://github.com/citation-file-format/cffconvert";
+    changelog = "https://github.com/citation-file-format/cffconvert/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ wentasah ];
+    mainProgram = "cffconvert";
+  };
+}
