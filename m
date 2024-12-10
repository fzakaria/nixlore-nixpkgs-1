From: "Lorenz Leutgeb" <lorenz@leutgeb.xyz>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_radicle-node:_1.0.0_=E2=86=92_1.1.0?=
Date: Tue, 10 Dec 2024 10:27:34 +0000
Message-ID: <363867.patch.ed95034b3cd3@nixpkgs.nixlore.dev>
In-Reply-To: <363867@nixpkgs.nixlore.dev>
References: <363867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363867/commits/ed95034b3cd31ac93e1f4c02754076c60c192274
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e33b3d67d1fb35328a216462d1772ac78bd90daa)
---
 ...5b5b5ad715e2b812087947281f0add9aa05e.patch | 22 +++++++++++++++++++
 pkgs/by-name/ra/radicle-node/package.nix      | 10 ++++++---
 2 files changed, 29 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ra/radicle-node/61865b5b5ad715e2b812087947281f0add9aa05e.patch

diff --git a/pkgs/by-name/ra/radicle-node/61865b5b5ad715e2b812087947281f0add9aa05e.patch b/pkgs/by-name/ra/radicle-node/61865b5b5ad715e2b812087947281f0add9aa05e.patch
new file mode 100644
index 000000000000..742ac55a7f54
--- /dev/null
+++ b/pkgs/by-name/ra/radicle-node/61865b5b5ad715e2b812087947281f0add9aa05e.patch
@@ -0,0 +1,22 @@
+commit 61865b5b5ad715e2b812087947281f0add9aa05e
+Author: Fintan Halpenny <fintan.halpenny@gmail.com>
+Date:   2024-11-19 14:38:38 +0100
+
+    cob: fix documentation
+    
+    `no_run` will compile but not run the code. Use `ignore` instead, and also added
+    `rust` for syntax highlighting.
+
+diff --git a/radicle-cob/src/backend/git/stable.rs b/radicle-cob/src/backend/git/stable.rs
+index 0d8ea27b..ef18ae55 100644
+--- a/radicle-cob/src/backend/git/stable.rs
++++ b/radicle-cob/src/backend/git/stable.rs
+@@ -53,7 +53,7 @@ pub fn read_timestamp() -> i64 {
+ ///
+ /// # Usage
+ ///
+-/// ```no_run
++/// ```rust, ignore
+ /// let oid1 = with_advanced_timestamp(|| cob.update("New revision OID"));
+ /// let oid2 = with_advanced_timestamp(|| cob.update("Another revision OID"));
+ /// ```
diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
index 8482cf0b7ea5..1100939c8e7a 100644
--- a/pkgs/by-name/ra/radicle-node/package.nix
+++ b/pkgs/by-name/ra/radicle-node/package.nix
@@ -18,15 +18,19 @@
 , xdg-utils
 }: rustPlatform.buildRustPackage rec {
   pname = "radicle-node";
-  version = "1.0.0";
+  version = "1.1.0";
   env.RADICLE_VERSION = version;
 
   src = fetchgit {
     url = "https://seed.radicle.xyz/z3gqcJUoA1n9HaHKufZs5FCSGazv5.git";
     rev = "refs/namespaces/z6MksFqXN3Yhqk8pTJdUGLwATkRfQvwZXPqR2qMEhbS9wzpT/refs/tags/v${version}";
-    hash = "sha256-sb0GroWfZWC9YCGby88eiPnhFCdDA9EUhVpoyuAA+Mk=";
+    hash = "sha256-M4oz9tWjI/eqV4Gz1b512MEmvsZ5u3R9y6P9VeeH9CA=";
   };
-  cargoHash = "sha256-+VjYX1gGf5aIGSQRMtvK6JI118X50HaxFwg5H14Vq7g=";
+  cargoHash = "sha256-QhTolHEzhdIkM5dn1o2CdbFy7JLCLHxd+IwcWl7MLQo=";
+
+  patches = [
+    ./61865b5b5ad715e2b812087947281f0add9aa05e.patch
+  ];
 
   nativeBuildInputs = [ asciidoctor installShellFiles makeWrapper ];
   nativeCheckInputs = [ git ];
