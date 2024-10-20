From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] sb-cga: remove override - use version from quicklisp
Date: Sun, 20 Oct 2024 01:20:23 +0000
Message-ID: <349892.patch.0b28573954cb@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892/commits/0b28573954cbb7e8b11334a404acd7e2f2f908c1
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 0de6aaba0b6e..5005877e220f 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -363,18 +363,6 @@ let
     ];
   };
 
-  sb-cga = build-asdf-system {
-    pname = "sb-cga";
-    version = "1.0.1";
-    src = pkgs.fetchFromGitHub {
-      owner = "nikodemus";
-      repo = "sb-cga";
-      rev = "9a554ea1c01cac998ff7eaa5f767bc5bcdc4c094";
-      sha256 = "sha256-iBM+VXu6JRqGmeIFzfXbGot+elvangmfSpDB7DjFpPg";
-    };
-    lispLibs = [ self.alexandria ];
-  };
-
   nsb-cga = super.nsb-cga.overrideLispAttrs (oa: {
     lispLibs = oa.lispLibs ++ [ self.sb-cga ];
   });
