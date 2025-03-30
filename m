From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: make trivialBuild respect error tunables at bytecompile time
Date: Sun, 30 Mar 2025 07:23:34 +0000
Message-ID: <394546.patch.e675cc064f89@nixpkgs.nixlore.dev>
In-Reply-To: <394546@nixpkgs.nixlore.dev>
References: <394546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394546/commits/e675cc064f896795f5ca2d98790601d2b95ed0b2
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a follow-up of 2f7cc5a7812bd4b4758312051a72b0a618072cd4.
---
 pkgs/applications/editors/emacs/build-support/trivial.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/build-support/trivial.nix b/pkgs/applications/editors/emacs/build-support/trivial.nix
index f95b6f3cdfc3..b37dfcccfb63 100644
--- a/pkgs/applications/editors/emacs/build-support/trivial.nix
+++ b/pkgs/applications/editors/emacs/build-support/trivial.nix
@@ -19,7 +19,12 @@ lib.extendMkDerivation {
             foundMakefile=1
           fi
 
-          emacs -l package -f package-initialize -L . --batch -f batch-byte-compile *.el
+          emacs -l package -f package-initialize \
+            --eval "(setq byte-compile-debug ${if finalAttrs.ignoreCompilationError then "nil" else "t"})" \
+            --eval "(setq byte-compile-error-on-warn ${
+              if finalAttrs.turnCompilationWarningToError then "t" else "nil"
+            })" \
+            -L . --batch -f batch-byte-compile *.el
 
           runHook postBuild
         '';
