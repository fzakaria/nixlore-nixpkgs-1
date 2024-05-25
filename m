From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.ms-vscode-cpptools: Remove unused LLVM directory
Date: Sat, 25 May 2024 14:04:54 +0000
Message-ID: <314606.patch.85def070eb68@nixpkgs.nixlore.dev>
In-Reply-To: <314606@nixpkgs.nixlore.dev>
References: <314606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314606/commits/85def070eb689ee56c0e26c67588708dea909ef9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves some bytes

(cherry picked from commit 437f15f5cd9e84801e00aa0bc0afbbc1ebebf446)
---
 .../editors/vscode/extensions/ms-vscode.cpptools/default.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
index 0e23614a166d..76112cd46efc 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
@@ -87,7 +87,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     touch "./install.lock"
 
     # Clang-format from nix package.
-    mv ./LLVM/ ./LLVM_orig
+    rm -rf ./LLVM
     mkdir "./LLVM/"
     find "${clang-tools}" -mindepth 1 -maxdepth 1 | xargs ln -s -t "./LLVM"
 
