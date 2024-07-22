From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacsPackages.elisp-ffi: adopted by AndersonTorres
Date: Mon, 22 Jul 2024 21:36:20 +0000
Message-ID: <329249.patch.50eaa3013005@nixpkgs.nixlore.dev>
In-Reply-To: <329249@nixpkgs.nixlore.dev>
References: <329249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329249/commits/50eaa3013005bcf181a9e38c65d4801f3a7b8235
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also implement passthru.updateScript and set meta.homepage
---
 .../elisp-packages/manual-packages/elisp-ffi/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix
index 4e21c8e8e79e..3bc5b686e548 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix
@@ -1,9 +1,10 @@
 {
   lib,
-  melpaBuild,
   fetchFromGitHub,
-  pkg-config,
   libffi,
+  melpaBuild,
+  pkg-config,
+  unstableGitUpdater,
 }:
 
 melpaBuild {
@@ -26,7 +27,10 @@ melpaBuild {
     make
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
+    homepage = "https://github.com/skeeto/elisp-ffi";
     description = "Emacs Lisp Foreign Function Interface";
     longDescription = ''
       This library provides an FFI for Emacs Lisp so that Emacs
@@ -35,5 +39,6 @@ melpaBuild {
       values on to Emacs.
     '';
     license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
   };
 }
