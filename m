From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libadasat: init at v25.0.0
Date: Thu, 13 Feb 2025 12:25:29 +0000
Message-ID: <381737.patch.1ac97d1cf4ca@nixpkgs.nixlore.dev>
In-Reply-To: <381737@nixpkgs.nixlore.dev>
References: <381737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381737/commits/1ac97d1cf4ca99b64897e56bf27e63653302a0d1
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
