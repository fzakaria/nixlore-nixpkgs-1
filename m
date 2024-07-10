From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ledgerwallet: 0.2.4 -> 0.5.0
Date: Wed, 10 Jul 2024 04:31:22 +0000
Message-ID: <326022.patch.bd3a7b661756@nixpkgs.nixlore.dev>
In-Reply-To: <326022@nixpkgs.nixlore.dev>
References: <326022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326022/commits/bd3a7b6617565f4e103653360800f01d40a61333
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ledgerwallet/default.nix   | 23 ++++++++++++++-----
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/ledgerwallet/default.nix b/pkgs/development/python-modules/ledgerwallet/default.nix
index b2100be0cbe2..8afa1ea14cb5 100644
--- a/pkgs/development/python-modules/ledgerwallet/default.nix
+++ b/pkgs/development/python-modules/ledgerwallet/default.nix
@@ -7,13 +7,13 @@
   click,
   construct,
   ecdsa,
-  flit-core,
   hidapi,
   intelhex,
   pillow,
-  protobuf3,
+  protobuf,
   requests,
   setuptools,
+  setuptools-scm,
   tabulate,
   toml,
   AppKit,
@@ -21,19 +21,19 @@
 
 buildPythonPackage rec {
   pname = "ledgerwallet";
-  version = "0.2.4";
+  version = "0.5.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "LedgerHQ";
     repo = "ledgerctl";
     rev = "v${version}";
-    hash = "sha256-IcStYYkKEdZxwgJKL8l2Y1BtO/Oncd4aKUAZD8umbHs=";
+    hash = "sha256-PBULYvyO3+YaW+a1/enJtKB/DR4ndL/o/WdpETbWyZ0=";
   };
 
   buildInputs = [
-    flit-core
     setuptools
+    setuptools-scm
   ] ++ lib.optionals stdenv.isDarwin [ AppKit ];
   propagatedBuildInputs = [
     cryptography
@@ -43,12 +43,23 @@ buildPythonPackage rec {
     hidapi
     intelhex
     pillow
-    protobuf3
+    protobuf
     requests
     tabulate
     toml
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"protobuf >=3.20,<4"' '"protobuf >=3.20"'
+  '';
+
+  # Regenerate protobuf bindings to lift the version upper-bound and enable
+  # compatibility the current default protobuf library.
+  preBuild = ''
+    protoc --python_out=. --pyi_out=. ledgerwallet/proto/*.proto
+  '';
+
   pythonImportsCheck = [ "ledgerwallet" ];
 
   meta = with lib; {
