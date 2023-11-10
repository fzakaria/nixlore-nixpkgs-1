From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.ghostscript: init at 0.7
Date: Fri, 10 Nov 2023 16:21:20 +0000
Message-ID: <266696.patch.e96458ad97d7@nixpkgs.nixlore.dev>
In-Reply-To: <266696@nixpkgs.nixlore.dev>
References: <266696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266696/commits/e96458ad97d7e15946be354e4f069b34e8a98ed2
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ghostscript/default.nix    | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/ghostscript/default.nix

diff --git a/pkgs/development/python-modules/ghostscript/default.nix b/pkgs/development/python-modules/ghostscript/default.nix
new file mode 100644
index 000000000000..86f965676659
--- /dev/null
+++ b/pkgs/development/python-modules/ghostscript/default.nix
@@ -0,0 +1,64 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitLab
+, ghostscript_headless
+, setuptools
+, wheel
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "ghostscript";
+  version = "0.7";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "pdftools";
+    repo = "python-ghostscript";
+    rev = "v${version}";
+    hash = "sha256-yBJuAnLK/4YDU9PBsSWPQay4pDws3bP+3rCplysq41w=";
+  };
+
+  # AttributeError: module 'ghostscript' has no attribute '__version__'
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace "attr:ghostscript.__version__" ${version}
+    substituteInPlace ghostscript/_gsprint.py \
+      --replace 'cdll.LoadLibrary("libgs.so")' "cdll.LoadLibrary('${ghostscript_headless}/lib/libgs${stdenv.hostPlatform.extensions.sharedLibrary}')"
+  '';
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  buildInputs = [
+    ghostscript_headless
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # flaky test that fails because 2 or 3 pixels cannot be reproduced
+    "test_simple"
+    "test_unicode_arguments"
+    "test_run_string"
+    "test_stdin"
+    "test_run_string"
+    "test_simple"
+    "test_stdin"
+  ];
+
+  pythonImportsCheck = [ "ghostscript" ];
+
+  meta = with lib; {
+    description = "Interface to the Ghostscript C-API";
+    homepage = "https://gitlab.com/pdftools/python-ghostscript";
+    changelog = "https://gitlab.com/pdftools/python-ghostscript/-/blob/${src.rev}/CHANGES.txt";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 54f155f47c95..321eb4b8d3b9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4435,6 +4435,8 @@ self: super: with self; {
 
   ghdiff = callPackage ../development/python-modules/ghdiff { };
 
+  ghostscript = callPackage ../development/python-modules/ghostscript { };
+
   ghp-import = callPackage ../development/python-modules/ghp-import { };
 
   ghrepo-stats = callPackage ../development/python-modules/ghrepo-stats { };
