From: "Koizel" <koizel.vtknz@aleeas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Formatting
Date: Wed, 23 Apr 2025 20:09:56 +0000
Message-ID: <401222.patch.3cc74f8f79f1@nixpkgs.nixlore.dev>
In-Reply-To: <401222@nixpkgs.nixlore.dev>
References: <401222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401222/commits/3cc74f8f79f10b5a7f4d6acd3725fdb9f43b469c
X-GitHub-Login: gabrielhdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 41 +++++++++++++---------
 1 file changed, 24 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index c8d8856cd4db..c0453040f5d5 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -541,23 +541,30 @@ let
       });
 
       flac-metadata-bindings = build-asdf-system {
-          pname = "flac-metadata-bindings";
-          version = "0.1.0";
-          src = pkgs.fetchFromGitLab {
-              domain = "forge.tedomum.net";
-              owner = "koizel";
-              repo = "cl-flac-metadata-bindings";
-              rev = "b0a4fb6c943dd7426b0f65dab1cfac1552f6d7bc";
-              hash = "sha256-3peGwYdwDeZc7tMxclQYHfv8546U0Ld2CM9PKinksIM=";
-          };
-          lispLibs = builtins.attrValues { inherit (self) anaphora cffi cl-ppcre check-it; };
-          nativeLibs = [ pkgs.flac ];
-          nativeBuildInputs = [ pkgs.flac ];
-          meta = {
-              description = "Bindings for the metadata part of the FLAC library";
-              homepage = "https://forge.tedomum.net/koizel/cl-flac-metadata-bindings";
-              license = pkgs.lib.licenses.bsd2;
-          };
+        pname = "flac-metadata-bindings";
+        version = "0.1.0";
+        src = pkgs.fetchFromGitLab {
+          domain = "forge.tedomum.net";
+          owner = "koizel";
+          repo = "cl-flac-metadata-bindings";
+          rev = "b0a4fb6c943dd7426b0f65dab1cfac1552f6d7bc";
+          hash = "sha256-3peGwYdwDeZc7tMxclQYHfv8546U0Ld2CM9PKinksIM=";
+        };
+        lispLibs = builtins.attrValues {
+          inherit (self)
+            anaphora
+            cffi
+            cl-ppcre
+            check-it
+            ;
+        };
+        nativeLibs = [ pkgs.flac ];
+        nativeBuildInputs = [ pkgs.flac ];
+        meta = {
+          description = "Bindings for the metadata part of the FLAC library";
+          homepage = "https://forge.tedomum.net/koizel/cl-flac-metadata-bindings";
+          license = pkgs.lib.licenses.bsd2;
+        };
       };
 
     }
