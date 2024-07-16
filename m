From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] dirsearch: init at 0.4.3
Date: Tue, 16 Jul 2024 05:08:18 +0000
Message-ID: <327560.patch.e786e65e2500@nixpkgs.nixlore.dev>
In-Reply-To: <327560@nixpkgs.nixlore.dev>
References: <327560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327560/commits/e786e65e2500eaf3987639c6435a5595b9fe826f
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dirsearch/package.nix | 60 +++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/di/dirsearch/package.nix

diff --git a/pkgs/by-name/di/dirsearch/package.nix b/pkgs/by-name/di/dirsearch/package.nix
new file mode 100644
index 000000000000..d308994dca01
--- /dev/null
+++ b/pkgs/by-name/di/dirsearch/package.nix
@@ -0,0 +1,60 @@
+{ lib
+, fetchFromGitHub
+, python3
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "dirsearch";
+  version = "0.4.3";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "maurosoria";
+    repo = "dirsearch";
+    rev = "v${version}";
+    hash = "sha256-eXB103qUB3m7V/9hlq2xv3Y3bIz89/pGJsbPZQ+AZXs=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    setuptools
+    pysocks
+    jinja2
+    certifi
+    urllib3
+    cryptography
+    cffi
+    defusedxml
+    markupsafe
+    pyopenssl
+    idna
+    chardet
+    charset-normalizer
+    requests
+    requests-ntlm
+    colorama
+    # ntlm-auth is unused?
+    pyparsing
+    beautifulsoup4
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
+  pythonImportsCheck = [ "dirsearch" ];
+  # Requires network connection
+  disabledTestPaths = [
+    "tests/reports/test_reports.py"
+    "tests/utils/test_schemedet.py"
+  ];
+
+  # setup.py creates a new temp directory for build
+  preInstall = ''
+    cp -r $TMP/dirsearch-install-*/dist .
+  '';
+
+  meta = {
+    description = "Advanced web path scanner";
+    homepage = "https://github.com/maurosoria/dirsearch";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "dirsearch";
+    maintainers = with lib.maintainers; [ emilytrau ];
+  };
+}
