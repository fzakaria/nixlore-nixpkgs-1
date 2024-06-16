From: "Jason Odoom" <jasonodoom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.verilogae: init at 1.0.0
Date: Sun, 16 Jun 2024 04:49:45 +0000
Message-ID: <320189.patch.132205e87903@nixpkgs.nixlore.dev>
In-Reply-To: <320189@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189/commits/132205e87903983178ac8f40af03387974a02a2c
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/verilogae/default.nix      | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/verilogae/default.nix

diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
new file mode 100644
index 000000000000..421dca01a1ab
--- /dev/null
+++ b/pkgs/development/python-modules/verilogae/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchurl,
+  stdenv,
+  buildPythonPackage,
+}:
+
+buildPythonPackage rec {
+  pname = "verilogae";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/aa/a6/9daea00745844faba44c2917c66838adfc315269f38518ecca49e6eb5fb5/verilogae-1.0.0-cp311-cp311-manylinux_2_17_x86_64.manylinux2014_x86_64.whl";
+    hash = "sha256-QsEVq/4c44xCkovOhXOj8Zh6rp4Ipq+NGjbTW25Fd6E=";
+  };
+  format = "wheel";
+
+  buildInputs = [ stdenv.cc.cc ];
+
+  pythonImportsCheck = [ "verilogae" ];
+
+  LD_LIBRARY_PATH = "${stdenv.cc.cc.lib}/lib/";
+
+  meta = {
+    description = "Verilog-A tool useful for compact model parameter extraction";
+    homepage = "https://man.sr.ht/~dspom/openvaf_doc/verilogae/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ jasonodoom ];
+    platforms = lib.platforms.linux;
+  };
+}
