From: "Koizel" <koizel.vtknz@aleeas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add the flac-metadata-bindings lisp module
Date: Wed, 23 Apr 2025 20:09:55 +0000
Message-ID: <401222.patch.93cb3e4bf786@nixpkgs.nixlore.dev>
In-Reply-To: <401222@nixpkgs.nixlore.dev>
References: <401222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401222/commits/93cb3e4bf7867a9808f301d694a5e42e95dedb5e
X-GitHub-Login: gabrielhdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 9acb067effaf..c8d8856cd4db 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -540,6 +540,26 @@ let
         };
       });
 
+      flac-metadata-bindings = build-asdf-system {
+          pname = "flac-metadata-bindings";
+          version = "0.1.0";
+          src = pkgs.fetchFromGitLab {
+              domain = "forge.tedomum.net";
+              owner = "koizel";
+              repo = "cl-flac-metadata-bindings";
+              rev = "b0a4fb6c943dd7426b0f65dab1cfac1552f6d7bc";
+              hash = "sha256-3peGwYdwDeZc7tMxclQYHfv8546U0Ld2CM9PKinksIM=";
+          };
+          lispLibs = builtins.attrValues { inherit (self) anaphora cffi cl-ppcre check-it; };
+          nativeLibs = [ pkgs.flac ];
+          nativeBuildInputs = [ pkgs.flac ];
+          meta = {
+              description = "Bindings for the metadata part of the FLAC library";
+              homepage = "https://forge.tedomum.net/koizel/cl-flac-metadata-bindings";
+              license = pkgs.lib.licenses.bsd2;
+          };
+      };
+
     }
     // optionalAttrs pkgs.config.allowAliases {
       cl-glib_dot_gio = throw "cl-glib_dot_gio was replaced by cl-gio";
