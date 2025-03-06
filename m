From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: patch mailcap.el to find pkgs.mailcap
Date: Thu, 06 Mar 2025 03:20:58 +0000
Message-ID: <387483.patch.a7b48467040e@nixpkgs.nixlore.dev>
In-Reply-To: <387483@nixpkgs.nixlore.dev>
References: <387483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387483/commits/a7b48467040e1ca08c4c8ad9c7e3ac3919b871cf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3761a22c768ba20b6c3f97751898ffb64aace5b9)
---
 pkgs/applications/editors/emacs/make-emacs.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index c4b595f74300..4ee90fbed900 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -45,6 +45,7 @@
   libxml2,
   llvmPackages_14,
   m17n_lib,
+  mailcap,
   mailutils,
   makeWrapper,
   motif,
@@ -238,6 +239,14 @@ mkDerivation (finalAttrs: {
       done
     ''
 
+    ''
+      substituteInPlace lisp/net/mailcap.el \
+        --replace-fail '"/etc/mime.types"' \
+                       '"/etc/mime.types" "${mailcap}/etc/mime.types"' \
+        --replace-fail '("/etc/mailcap" system)' \
+                       '("/etc/mailcap" system) ("${mailcap}/etc/mailcap" system)'
+    ''
+
     ""
   ];
 
