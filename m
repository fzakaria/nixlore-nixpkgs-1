From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libadasat: init at 25.0.0
Date: Sat, 15 Feb 2025 20:24:46 +0000
Message-ID: <382408.patch.fe605baa2b94@nixpkgs.nixlore.dev>
In-Reply-To: <382408@nixpkgs.nixlore.dev>
References: <382408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382408/commits/fe605baa2b945a25bd7b0d80410a484d85f1c25f
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../ada-modules/libadasat/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/ada-packages.nix               |  1 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/ada-modules/libadasat/default.nix

diff --git a/pkgs/development/ada-modules/libadasat/default.nix b/pkgs/development/ada-modules/libadasat/default.nix
new file mode 100644
index 000000000000..d5fd42ce300d
--- /dev/null
+++ b/pkgs/development/ada-modules/libadasat/default.nix
@@ -0,0 +1,38 @@
+{
+  fetchFromGitHub,
+  gnat,
+  gprbuild,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libadasat";
+  version = "25.0.0";
+
+  src = fetchFromGitHub {
+    owner = "AdaCore";
+    repo = "AdaSAT";
+    rev = "v${version}";
+    sha256 = "sha256-ahT3HP2n866wFZmsh1nKLz8tVuIYWgInE2HsHroCihk=";
+  };
+
+  nativeBuildInputs = [
+    gnat
+    gprbuild
+  ];
+
+  makeFlags = [
+    "BUILD_MODE=prod"
+    "all-libs"
+    "INSTALL_DIR=$(out)"
+  ];
+
+  meta = with lib; {
+    description = "Implementation of a DPLL-based SAT solver in Ada";
+    homepage = "https://github.com/AdaCore/adasat";
+    maintainers = with maintainers; [ felixsinger ];
+    license = licenses.asl20;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/ada-packages.nix b/pkgs/top-level/ada-packages.nix
index d2f86c0c1301..797b82428291 100644
--- a/pkgs/top-level/ada-packages.nix
+++ b/pkgs/top-level/ada-packages.nix
@@ -18,6 +18,7 @@ makeScopeWithSplicing' {
     gprbuild      = self.callPackage ../development/ada-modules/gprbuild { };
 
     xmlada = self.callPackage ../development/ada-modules/xmlada { };
+    libadasat = self.callPackage ../development/ada-modules/libadasat { };
 
     gnatprove = self.callPackage ../development/ada-modules/gnatprove {
       ocamlPackages = pkgs.ocaml-ng.ocamlPackages_4_14;
