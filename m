From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] trivial-clock: remove override - use version from quicklisp
Date: Sun, 20 Oct 2024 01:20:18 +0000
Message-ID: <349892.patch.61d8086d8688@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892/commits/61d8086d868827e6fc7d69a513d7296b7da40af3
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 76073f1da355..ad764f48b8ac 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -313,19 +313,6 @@ let
     ];
   };
 
-  trivial-clock = build-asdf-system {
-    pname = "trivial-clock";
-    version = "trunk";
-    src = pkgs.fetchFromGitHub {
-      owner = "ak-coram";
-      repo = "cl-trivial-clock";
-      rev = "641e12ab1763914996beb1ceee67aabc9f1a3b1e";
-      hash = "sha256-mltQEJ2asxyQ/aS/9BuWmN3XZ9bGmmkopcF5YJU1cPk=";
-    };
-    systems = [ "trivial-clock" "trivial-clock/test" ];
-    lispLibs = [ self.cffi self.fiveam ];
-  };
-
   frugal-uuid = build-asdf-system {
     pname = "frugal-uuid";
     version = "trunk";
