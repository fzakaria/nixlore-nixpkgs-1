From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.rustworkx: switch to pypa builder
Date: Sat, 02 Nov 2024 13:41:17 +0000
Message-ID: <353123.patch.b685ddd6b8e2@nixpkgs.nixlore.dev>
In-Reply-To: <353123@nixpkgs.nixlore.dev>
References: <353123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353123/commits/b685ddd6b8e2e733c17c060969ae5d0dafd11391
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rustworkx/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rustworkx/default.nix b/pkgs/development/python-modules/rustworkx/default.nix
index 2fa64b6d7bc4..8cda7ed35704 100644
--- a/pkgs/development/python-modules/rustworkx/default.nix
+++ b/pkgs/development/python-modules/rustworkx/default.nix
@@ -4,6 +4,7 @@
   cargo,
   rustPlatform,
   rustc,
+  setuptools,
   setuptools-rust,
   numpy,
   fixtures,
@@ -17,11 +18,11 @@
 buildPythonPackage rec {
   pname = "rustworkx";
   version = "0.15.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Qiskit";
-    repo = pname;
+    repo = "rustworkx";
     rev = version;
     hash = "sha256-0WYgShihTBM0e+MIhON0dnhZug6l280tZcVp3KF1Jq0=";
   };
@@ -32,12 +33,16 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    setuptools-rust
     rustPlatform.cargoSetupHook
     cargo
     rustc
   ];
 
+  build-system = [
+    setuptools
+    setuptools-rust
+  ];
+
   buildInputs = [ numpy ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   checkInputs = [
