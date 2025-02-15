From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] template-parser: init at 25.0.0
Date: Sat, 15 Feb 2025 20:24:50 +0000
Message-ID: <382408.patch.a22149d3a06d@nixpkgs.nixlore.dev>
In-Reply-To: <382408@nixpkgs.nixlore.dev>
References: <382408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382408/commits/a22149d3a06d4877609a1e7befa9dae1420892c1
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../ada-modules/template-parser/default.nix   | 36 +++++++++++++++++++
 pkgs/top-level/ada-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/ada-modules/template-parser/default.nix

diff --git a/pkgs/development/ada-modules/template-parser/default.nix b/pkgs/development/ada-modules/template-parser/default.nix
new file mode 100644
index 000000000000..d3395cf9f3d2
--- /dev/null
+++ b/pkgs/development/ada-modules/template-parser/default.nix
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
+  pname = "template-parser";
+  version = "25.0.0";
+
+  src = fetchFromGitHub {
+    owner = "AdaCore";
+    repo = "templates-parser";
+    rev = "v${version}";
+    sha256 = "sha256-92qjHZKFwOCwcMOXjMN3dmrHYOi6AGJT3qCXW9Ikdo4=";
+  };
+
+  nativeBuildInputs = [
+    gnat
+    gprbuild
+  ];
+
+  makeFlags = [
+    "prefix=$(out)"
+  ];
+
+  meta = with lib; {
+    description = "AWS templates engine.";
+    homepage = "https://github.com/AdaCore/templates-parser";
+    maintainers = with maintainers; [ felixsinger ];
+    license = licenses.gpl3;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/ada-packages.nix b/pkgs/top-level/ada-packages.nix
index 8977d755c2ed..f26555004ea9 100644
--- a/pkgs/top-level/ada-packages.nix
+++ b/pkgs/top-level/ada-packages.nix
@@ -26,6 +26,8 @@ makeScopeWithSplicing' {
 
     libmarkdown = self.callPackage ../development/ada-modules/libmarkdown { };
 
+    template-parser = self.callPackage ../development/ada-modules/template-parser { };
+
     gnatprove = self.callPackage ../development/ada-modules/gnatprove {
       ocamlPackages = pkgs.ocaml-ng.ocamlPackages_4_14;
     };
