From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] emacsPackages.prisma-mode: add missing dependency lsp-mode
Date: Sat, 17 Aug 2024 19:05:50 +0000
Message-ID: <335440.patch.bab27735f692@nixpkgs.nixlore.dev>
In-Reply-To: <335440@nixpkgs.nixlore.dev>
References: <335440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335440/commits/bab27735f692d6de2d98a3d620b0956c698f05a6
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/prisma-mode/package.nix  | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prisma-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prisma-mode/package.nix
index 41ce7957e758..feab7350cad9 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prisma-mode/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prisma-mode/package.nix
@@ -3,13 +3,17 @@
   fetchFromGitHub,
   melpaBuild,
   js2-mode,
+  lsp-mode,
 }:
 
 melpaBuild {
   pname = "prisma-mode";
   version = "0-unstable-2021-12-07";
 
-  packageRequires = [ js2-mode ];
+  packageRequires = [
+    js2-mode
+    lsp-mode
+  ];
 
   src = fetchFromGitHub {
     owner = "pimeys";
