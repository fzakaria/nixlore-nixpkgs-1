From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions: make `pname` optional
Date: Mon, 02 Dec 2024 11:08:32 +0000
Message-ID: <361052.patch.09801c985b44@nixpkgs.nixlore.dev>
In-Reply-To: <361052@nixpkgs.nixlore.dev>
References: <361052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361052/commits/09801c985b4449de0736603b1c2d8652bfab4b93
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many code in the wild still use `vscode-utils.buildVscodeExtension`
with the `name` argument, so it would be better to make it optional.

For example, a github code search of `buildVscodeExtension` returns 100+
results, most of them uses the `name` argument:

  https://github.com/search?q=buildVscodeExtension+language%3ANix&type=code&l=Nix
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
