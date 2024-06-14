From: "Michal Atlas" <michal_atlas+git@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sbclPackages.fset: 20200925 -> 1.4.0
Date: Fri, 14 Jun 2024 01:11:54 +0000
Message-ID: <319688.patch.96d481a0656c@nixpkgs.nixlore.dev>
In-Reply-To: <319688@nixpkgs.nixlore.dev>
References: <319688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319688/commits/96d481a0656cba9b2a2a8031feec0e073f7e8113
X-GitHub-Login: Michal-Atlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 307bd90dd72e..480b304ca221 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -893,6 +893,26 @@ let
     };
   });
 
+  fset = super.fset.overrideLispAttrs (old: rec {
+    version = "1.4.0";
+    src = pkgs.fetchFromGitHub {
+      owner = "slburson";
+      repo = "fset";
+      rev = "v${version}";
+      hash = "sha256-alO8Ek5Xpyl5N99/LgyIZ50aoRbY7bKh3XBntFV6Q5k=";
+    };
+    lispLibs = with super; [
+      self.misc-extensions
+      mt19937
+      named-readtables
+    ];
+    meta = {
+      description = "functional collections library";
+      homepage = "https://gitlab.common-lisp.net/fset/fset/-/wikis/home";
+      license = pkgs.lib.licenses.llgpl21;
+    };
+  });
+
   });
 
 in packages
