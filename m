From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] c-stdaux: init at 1.5.0
Date: Sun, 02 Mar 2025 18:06:59 +0000
Message-ID: <386440.patch.4bba34ce4b36@nixpkgs.nixlore.dev>
In-Reply-To: <386440@nixpkgs.nixlore.dev>
References: <386440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386440/commits/4bba34ce4b36f7950bfc8aa587e695fc4fd34a32
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c-/c-stdaux/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/c-/c-stdaux/package.nix

diff --git a/pkgs/by-name/c-/c-stdaux/package.nix b/pkgs/by-name/c-/c-stdaux/package.nix
new file mode 100644
index 000000000000..17e04f450087
--- /dev/null
+++ b/pkgs/by-name/c-/c-stdaux/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "c-stdaux";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "c-util";
+    repo = "c-stdaux";
+    tag = "v${version}";
+    hash = "sha256-MsnuEyVCmOIr/q6I1qyPsNXp48jxIEcXoYLHbOAZtW0=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://github.com/c-util/c-stdaux";
+    description = "Auxiliary macros and functions for the C standard library";
+    changelog = "https://github.com/c-util/c-stdaux/releases/tag/${src.tag}";
+    license = with lib.licenses; [
+      asl20
+      lgpl2Plus
+    ];
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
