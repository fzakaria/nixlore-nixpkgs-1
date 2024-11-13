From: "Jean-Luc Jox" <jeanluc.jox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kittycad-kcl-lsp: init at 0.1.61
Date: Wed, 13 Nov 2024 13:16:20 +0000
Message-ID: <355668.patch.892b1f3a1c74@nixpkgs.nixlore.dev>
In-Reply-To: <355668@nixpkgs.nixlore.dev>
References: <355668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355668/commits/892b1f3a1c74dfa80217510f653525ead76c02a1
X-GitHub-Login: jljox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kittycad-kcl-lsp/package.nix | 31 ++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ki/kittycad-kcl-lsp/package.nix

diff --git a/pkgs/by-name/ki/kittycad-kcl-lsp/package.nix b/pkgs/by-name/ki/kittycad-kcl-lsp/package.nix
new file mode 100644
index 000000000000..d78ca6390929
--- /dev/null
+++ b/pkgs/by-name/ki/kittycad-kcl-lsp/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "kittycad-kcl-lsp";
+  version = "0.1.61";
+
+  src = fetchFromGitHub {
+    owner = "KittyCAD";
+    repo = "kcl-lsp";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-VtrR4v0BJWYdoYFDJpWnmVqDhZMlPGm+g9yjxYfcFxQ=";
+  };
+
+  cargoHash = "sha256-51eFOJnc/GqgXtfVx/omR+KuC7x/oKGGR+s0z6nKXBg=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  meta = {
+    description = "KittyCAD KCL language server";
+    changelog = "https://github.com/KittyCAD/kcl-lsp/releases/tag/v${version}";
+    homepage = "https://github.com/KittyCAD/kcl-lsp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jljox ];
+    mainProgram = "kittycad-kcl-lsp";
+  };
+}
