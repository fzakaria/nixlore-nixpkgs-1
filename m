From: "Rob Glossop" <robgssp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbclPackages._3d-math: build fix
Date: Sun, 08 Dec 2024 07:22:54 +0000
Message-ID: <363106.patch.83d059ddf7ae@nixpkgs.nixlore.dev>
In-Reply-To: <363106@nixpkgs.nixlore.dev>
References: <363106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363106/commits/83d059ddf7ae5963fc2957a3baf5b5c1a51273f3
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3d-math needs a >=4GB heap size to build, so ensure this, at least on SBCL.
---
 pkgs/development/lisp-modules/ql.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 88e3b3b4d274..96baffcf3618 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -283,6 +283,9 @@ let
     vk = super.vk.overrideLispAttrs (o: {
       nativeLibs = [ pkgs.vulkan-loader ];
     });
+    _3d-math = super._3d-math.overrideLispAttrs (o: {
+      flags = o.flags ++ (if o.program == "sbcl" then [ "--dynamic-space-size 4096" ] else [ ]);
+    });
   });
 
   qlpkgs =
