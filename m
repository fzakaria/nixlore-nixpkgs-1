From: "Alex Segura" <alex@Alexs-MacBook-Pro.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lispPackages.gt: add gt/full system and dependencies to gt
Date: Fri, 01 Nov 2024 20:06:39 +0000
Message-ID: <352971.patch.503f83ee1833@nixpkgs.nixlore.dev>
In-Reply-To: <352971@nixpkgs.nixlore.dev>
References: <352971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352971/commits/503f83ee18332f615b2da36d7ca61f8c9853c35c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The grammatech utilities library uses asdf package-inferred systems. With only
the "gt" system, fasls for the remaining components do not get compiled, leading
to breakage of packages depending on gt.
---
 pkgs/development/lisp-modules/ql.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 88e3b3b4d274..eb5db4e0b66f 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -283,6 +283,17 @@ let
     vk = super.vk.overrideLispAttrs (o: {
       nativeLibs = [ pkgs.vulkan-loader ];
     });
+    gt = super.gt.overrideLispAttrs (o: {
+      systems = o.systems ++ [ "gt/full" ];
+      lispLibs = o.lispLibs ++ [
+        self.flexi-streams
+        self.cl-dot
+        self.file-attributes
+        self.asdf-encodings
+        self.arrow-macros
+        self.metabang-bind
+      ];
+    });
   });
 
   qlpkgs =
