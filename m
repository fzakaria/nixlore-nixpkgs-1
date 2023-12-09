From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.pkgs.trec-car-tools: init at 2.6
Date: Sat, 09 Dec 2023 19:10:42 +0000
Message-ID: <273185.patch.7274a35eaa37@nixpkgs.nixlore.dev>
In-Reply-To: <273185@nixpkgs.nixlore.dev>
References: <273185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273185/commits/7274a35eaa370e87451f7276747a6850aeb218dd
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trec-car-tools/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/trec-car-tools/default.nix

diff --git a/pkgs/development/python-modules/trec-car-tools/default.nix b/pkgs/development/python-modules/trec-car-tools/default.nix
new file mode 100644
index 000000000000..5179c15e0eaa
--- /dev/null
+++ b/pkgs/development/python-modules/trec-car-tools/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, cbor
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "trec-car-tools";
+  version = "2.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-L84t4SAiT9VpsVHVvtNYpO0zTmQ4ibnj3+Plo9FdIcg=";
+  };
+
+  propagatedBuildInputs = [
+    cbor
+    numpy
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/TREMA-UNH/trec-car-tools/python3";
+    license = licenses.bsd3;
+    description = "Support tools for TREC CAR participants";
+    maintainers = [ maintainers.gm6k ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a33be73fdec2..2de2bdece6c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14405,6 +14405,8 @@ self: super: with self; {
 
   transmissionrpc = callPackage ../development/python-modules/transmissionrpc { };
 
+  trec-car-tools = callPackage ../development/python-modules/trec-car-tools { };
+
   trectools = callPackage ../development/python-modules/trectools { };
 
   tree-sitter = callPackage ../development/python-modules/tree-sitter { };
