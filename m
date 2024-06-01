From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] sbclPackages.quri_20240328 init at 20240328-git
Date: Sat, 01 Jun 2024 13:38:54 +0000
Message-ID: <316427.patch.3c84abefa9ce@nixpkgs.nixlore.dev>
In-Reply-To: <316427@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427/commits/3c84abefa9cec52e9334eb8c349b30a89395a9a2
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index c93a99e07a79..311aadc61da8 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -368,6 +368,16 @@ let
     ];
   };
 
+  quri_20240328 = (super.quri.overrideAttrs (final: prev: {
+    version = "20240328-git";
+    src = pkgs.fetchFromGitHub {
+      owner = "fukamachi";
+      repo = "quri";
+      rev = "03ecaf3771561d713e58a9c5c22b4d95a7592527";
+      sha256 = "sha256-YqZFZvGVD2QRkD7wFyLEBHn+5mFVHfhxSkcv/nY1qbU=";
+    };
+  }));
+
   nyxt-gtk = build-asdf-system {
     pname = "nyxt";
     version = "3.11.6";
@@ -416,7 +426,6 @@ let
       unix-opts
       cluffer
       cl-cffi-gtk
-      quri
       sqlite
       # TODO: Remove these overrides after quicklisp updates past the June 2023 release
       (trivial-clipboard.overrideAttrs (final: prev: {
@@ -456,6 +465,7 @@ let
       iterate
       symbol-munger
     ]) ++ (with self; [
+      quri_20240328
       history-tree
       nhooks
       nkeymaps
