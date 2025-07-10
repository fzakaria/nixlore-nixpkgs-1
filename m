From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode-extensions.reditorsupport.r: fix missing reditorsupport.r-syntax extension
Date: Thu, 10 Jul 2025 15:42:47 +0000
Message-ID: <424081.patch.f453081c0e5c@nixpkgs.nixlore.dev>
In-Reply-To: <424081@nixpkgs.nixlore.dev>
References: <424081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424081/commits/f453081c0e5c4634c42d075b736fc7d30e26d86c
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/reditorsupport.r/default.nix   | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
index ab4a4f2cfa36..47634c36f4f6 100644
--- a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
@@ -6,7 +6,9 @@
   languageserver ? rPackages.languageserver,
   R,
   radian,
+  r-syntax ? vscode-extensions.reditorsupport.r-syntax,
 
+  vscode-extensions,
   rPackages,
 }:
 
@@ -21,6 +23,9 @@ vscode-utils.buildVscodeMarketplaceExtension {
     jq
     moreutils
   ];
+  propagatedExtensions = [
+    r-syntax
+  ];
   postInstall = ''
     cd "$out/$installPrefix"
     jq '.contributes.configuration.properties."r.rpath.mac".default = "${lib.getExe' R "R"}"' package.json | sponge package.json
