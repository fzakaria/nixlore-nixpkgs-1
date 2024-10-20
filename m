From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] misc-extensions: remove override - use version from quicklisp
Date: Sun, 20 Oct 2024 01:20:24 +0000
Message-ID: <349892.patch.8a19a34dd865@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892/commits/8a19a34dd8653509da13301fea9a9f26fe359862
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 5005877e220f..cd26231f263c 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -427,17 +427,6 @@ let
     meta.mainProgram = "qlot";
   };
 
-  misc-extensions = super.misc-extensions.overrideLispAttrs (old: rec {
-    version = "4.0.3";
-    src = pkgs.fetchFromGitLab {
-      domain = "gitlab.common-lisp.net";
-      owner = "misc-extensions";
-      repo = "misc-extensions";
-      rev = "v${version}";
-      hash = "sha256-bDNI4mIaNw/rf7ZwvwolKo6+mUUxsgubGUd/988sHAo=";
-    };
-  });
-
   fset = super.fset.overrideLispAttrs (old: rec {
     version = "1.4.0";
     src = pkgs.fetchFromGitHub {
