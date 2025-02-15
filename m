From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libvss: init at 25.0.0
Date: Sat, 15 Feb 2025 20:24:47 +0000
Message-ID: <382408.patch.2c2d9ebf56a6@nixpkgs.nixlore.dev>
In-Reply-To: <382408@nixpkgs.nixlore.dev>
References: <382408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382408/commits/2c2d9ebf56a6cc5730f7ef5a0702086fbfa0d4f4
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../ada-modules/libvss/default.nix            | 36 +++++++++++++++++++
 pkgs/top-level/ada-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/ada-modules/libvss/default.nix

diff --git a/pkgs/development/ada-modules/libvss/default.nix b/pkgs/development/ada-modules/libvss/default.nix
new file mode 100644
index 000000000000..46625ee71f95
--- /dev/null
+++ b/pkgs/development/ada-modules/libvss/default.nix
@@ -0,0 +1,36 @@
+{
+  fetchFromGitHub,
+  gnat,
+  gprbuild,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libvss";
+  version = "25.0.0";
+
+  src = fetchFromGitHub {
+    owner = "AdaCore";
+    repo = "VSS";
+    rev = "v${version}";
+    sha256 = "sha256-XD5orxMGXFBVvc9UjSLXGb0yP5tDGNubykQ1b0B9o/k=";
+  };
+
+  nativeBuildInputs = [
+    gnat
+    gprbuild
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  meta = with lib; {
+    description = "A high level string and text processing library.";
+    homepage = "https://github.com/AdaCore/VSS";
+    maintainers = with maintainers; [ felixsinger ];
+    license = licenses.asl20;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/ada-packages.nix b/pkgs/top-level/ada-packages.nix
index 797b82428291..8c7cbadd0613 100644
--- a/pkgs/top-level/ada-packages.nix
+++ b/pkgs/top-level/ada-packages.nix
@@ -20,6 +20,8 @@ makeScopeWithSplicing' {
     xmlada = self.callPackage ../development/ada-modules/xmlada { };
     libadasat = self.callPackage ../development/ada-modules/libadasat { };
 
+    libvss = self.callPackage ../development/ada-modules/libvss { };
+
     gnatprove = self.callPackage ../development/ada-modules/gnatprove {
       ocamlPackages = pkgs.ocaml-ng.ocamlPackages_4_14;
     };
