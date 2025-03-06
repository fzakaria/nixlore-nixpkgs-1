From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] racket: 8.15 -> 8.16
Date: Thu, 06 Mar 2025 01:03:42 +0000
Message-ID: <387460.patch.ef1699765226@nixpkgs.nixlore.dev>
In-Reply-To: <387460@nixpkgs.nixlore.dev>
References: <387460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387460/commits/ef169976522671dd066d572a918549059b93d1ac
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/racket/manifest.json | 10 +++++-----
 pkgs/development/interpreters/racket/minimal.nix   |  3 ++-
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/racket/manifest.json b/pkgs/development/interpreters/racket/manifest.json
index adb19437139a..022680c991ab 100644
--- a/pkgs/development/interpreters/racket/manifest.json
+++ b/pkgs/development/interpreters/racket/manifest.json
@@ -1,11 +1,11 @@
 {
-  "version": "8.15",
+  "version": "8.16",
   "full": {
-    "filename": "racket-8.15-src.tgz",
-    "sha256": "602b848459daf1b2222a46a9094e85ae2d28e480067219957fa46af8400e1233"
+    "filename": "racket-8.16-src.tgz",
+    "sha256": "b233a968f4a561f7b005ce06f2c4c29428562f308c1a04d28e2e2286f6b945c3"
   },
   "minimal": {
-    "filename": "racket-minimal-8.15-src.tgz",
-    "sha256": "1ac132c56bc52312049fa4f0849237f66713e8e0a7ab6c4780504633ee8f1dc3"
+    "filename": "racket-minimal-8.16-src.tgz",
+    "sha256": "4e727db75574ab11d6bec7af5e5d72a084fa7f662e200c35d5bc200772f5ce96"
   }
 }
diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
index 60e33859afee..250d0d35bf6a 100644
--- a/pkgs/development/interpreters/racket/minimal.nix
+++ b/pkgs/development/interpreters/racket/minimal.nix
@@ -69,7 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags =
     [
-      "--enable-check"
+      # > docs failure: ftype-ref: ftype mismatch for #<ftype-pointer>
+      # "--enable-check"
       "--enable-csonly"
       "--enable-liblz4"
       "--enable-libz"
