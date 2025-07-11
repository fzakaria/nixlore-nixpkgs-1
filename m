From: "Ifiok Jr." <ifiokotung@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsp-ai: compile only `lsp-ai`
Date: Fri, 11 Jul 2025 09:51:35 +0000
Message-ID: <424277.patch.bf841d4bb814@nixpkgs.nixlore.dev>
In-Reply-To: <424277@nixpkgs.nixlore.dev>
References: <424277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424277/commits/bf841d4bb8144267e6a49546aa310551a090fc27
X-GitHub-Login: ifiokjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsp-ai/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
index 85ab9766bfb9..1a1f0baaedf2 100644
--- a/pkgs/by-name/ls/lsp-ai/package.nix
+++ b/pkgs/by-name/ls/lsp-ai/package.nix
@@ -50,6 +50,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-KR6BmYj3q9w0yGHFq9+l1x989XjiG3mkaZiyDGCYWPA=";
 
+  # Ensure that only the `lsp-ai` package is built (excluding `xtask`)
+  cargoBuildFlags = [
+    "--package"
+    "lsp-ai"
+  ];
+
   nativeBuildInputs = [
     pkg-config
     cmake
