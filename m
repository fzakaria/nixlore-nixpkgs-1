From: "Nils" <mail@nils.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rtf_tokenize: init at 1.0.0
Date: Sat, 01 Mar 2025 23:23:21 +0000
Message-ID: <386254.patch.1a017aae3518@nixpkgs.nixlore.dev>
In-Reply-To: <386254@nixpkgs.nixlore.dev>
References: <386254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386254/commits/1a017aae351801c979f7175e32257f26d2745c5d
X-GitHub-Login: nilscc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rtf_tokenize/default.nix   | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/rtf_tokenize/default.nix

diff --git a/pkgs/development/python-modules/rtf_tokenize/default.nix b/pkgs/development/python-modules/rtf_tokenize/default.nix
new file mode 100644
index 000000000000..0bf5d21bc903
--- /dev/null
+++ b/pkgs/development/python-modules/rtf_tokenize/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "rtf_tokenize";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    inherit pname version;
+    owner = "openstenoproject";
+    repo = "rtf_tokenize";
+    rev = "${version}";
+    hash = "sha256-zwD2sRYTY1Kmm/Ag2hps9VRdUyQoi4zKtDPR+F52t9A=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  pythonImportsCheck = [ "rtf_tokenize" ];
+
+  meta = with lib; {
+    description = "A simple RTF tokenizer.";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [
+      nilscc
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41bf5177dce9..1bb4bd63ae6a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7954,6 +7954,8 @@ self: super: with self; {
 
   rtfunicode = callPackage ../development/python-modules/rtfunicode { };
 
+  rtf_tokenize = callPackage ../development/python-modules/rtf_tokenize { };
+
   rtmixer = callPackage ../development/python-modules/rtmixer { };
 
   regress = callPackage ../development/python-modules/regress { };
