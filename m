From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] python3Packages.kaldiio: init at 2.18.0
Date: Sat, 14 Dec 2024 08:52:53 +0000
Message-ID: <365139.patch.fb24ebba82cd@nixpkgs.nixlore.dev>
In-Reply-To: <365139@nixpkgs.nixlore.dev>
References: <365139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365139/commits/fb24ebba82cd0c8c5ae820daa1deb0ea44d021d2
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kaldiio/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/kaldiio/default.nix

diff --git a/pkgs/development/python-modules/kaldiio/default.nix b/pkgs/development/python-modules/kaldiio/default.nix
new file mode 100644
index 000000000000..3e5e85927044
--- /dev/null
+++ b/pkgs/development/python-modules/kaldiio/default.nix
@@ -0,0 +1,35 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+  # Dependencies
+  numpy,
+}:
+buildPythonPackage rec {
+  pname = "kaldiio";
+  version = "2.18.0";
+  src = fetchFromGitHub {
+    owner = "nttcslab-sp";
+    repo = "kaldiio";
+    tag = "v${version}";
+    hash = "sha256-B7jkz7GK3emgVrAFTKV5+CS1BWKnxk608rHWRLCBX8o=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+  ];
+
+  postPatch = ''
+    substituteInPlace "setup.py" \
+      --replace-fail '"pytest-runner"' ""
+  '';
+
+  pythonImportsCheck = [ "kaldiio" ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "Pure python module for reading and writing kaldi ark files";
+    homepage = "https://github.com/nttcslab-sp/kaldiio";
+    license = with lib.licenses; [ unfreeRedistributable ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e6238b0ab970..97d7e131f9bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6871,6 +6871,8 @@ self: super: with self; {
 
   kaldi-active-grammar = callPackage ../development/python-modules/kaldi-active-grammar { };
 
+  kaldiio = callPackage ../development/python-modules/kaldiio { };
+
   kaleido = callPackage ../development/python-modules/kaleido { };
 
   kalshi-python = callPackage ../development/python-modules/kalshi-python {};
