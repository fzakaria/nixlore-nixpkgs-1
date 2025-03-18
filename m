From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vscode-extensions: make `pname` optional
Date: Tue, 18 Mar 2025 20:48:30 +0000
Message-ID: <391077.patch.6db5a533dff3@nixpkgs.nixlore.dev>
In-Reply-To: <391077@nixpkgs.nixlore.dev>
References: <391077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391077/commits/6db5a533dff331c201e81a9a8504e960acf50f86
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many code in the wild still use `vscode-utils.buildVscodeExtension`
with the `name` argument, so it would be better to make it optional.

For example, a github code search of `buildVscodeExtension` returns 100+
results, most of them uses the `name` argument:

  https://github.com/search?q=buildVscodeExtension+language%3ANix&type=code&l=Nix

(cherry picked from commit 09801c985b4449de0736603b1c2d8652bfab4b93)
---
 .../editors/vscode/extensions/vscode-utils.nix             | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
index bd0390eaa84b..74d674dced92 100644
--- a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
+++ b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
@@ -11,7 +11,7 @@
 let
   buildVscodeExtension =
     a@{
-      pname,
+      pname ? null, # Only optional for backward compatibility.
       src,
       # Same as "Unique Identifier" on the extension's web page.
       # For the moment, only serve as unique extension dir.
@@ -37,9 +37,10 @@ let
         "vscodeExtUniqueId"
         "pname"
       ])
-      // {
-
+      // (lib.optionalAttrs (pname != null) {
         pname = "vscode-extension-${pname}";
+      })
+      // {
 
         passthru = passthru // {
           inherit vscodeExtPublisher vscodeExtName vscodeExtUniqueId;
