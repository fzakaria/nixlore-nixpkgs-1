From: "Filippo Biondi" <filibiondi2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dts-lsp: init at 0.1.5-unstable-2025-03-24
Date: Sun, 18 May 2025 11:21:58 +0000
Message-ID: <408334.patch.6e4f20c77f55@nixpkgs.nixlore.dev>
In-Reply-To: <408334@nixpkgs.nixlore.dev>
References: <408334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408334/commits/6e4f20c77f55da719b01046cab70ca6012d440ac
X-GitHub-Login: filippo-biondi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dts-lsp/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/dt/dts-lsp/package.nix

diff --git a/pkgs/by-name/dt/dts-lsp/package.nix b/pkgs/by-name/dt/dts-lsp/package.nix
new file mode 100644
index 000000000000..fd7710dfb456
--- /dev/null
+++ b/pkgs/by-name/dt/dts-lsp/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage ({
+  pname = "dts-lsp";
+  version = "0.1.5-unstable-2025-03-24";
+
+  src = fetchFromGitHub {
+    owner = "igor-prusov";
+    repo = "dts-lsp";
+    rev = "e43331e09a4a2e6a8f770194cce2f4bb58507f1a";
+    hash = "sha256-qoUzkV+RpT+unROz8IZHDwrRDePU1JXfbRusfi9b+ys=";
+  };
+
+  cargoHash = "sha256-NWmdGmM0cdvhscPxjYlIJKgf9towHh+BfY8cuGbS3MA=";
+
+  meta = {
+    description = "LSP for DTS files built on top of tree-sitter-devicetree grammar";
+    homepage = "https://github.com/igor-prusov/dts-lsp";
+    license = lib.licenses.mit;
+    mainProgram = "dts-lsp";
+    maintainers = with lib.maintainers; [ filippo-biondi ];
+    platforms = with lib.platforms; darwin ++ linux;
+  };
+})
