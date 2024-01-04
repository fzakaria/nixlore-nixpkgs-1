From: "Robert Glossop" <robgssp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sbclPackages.cl-autowrap: compile cl-autowrap/libffi
Date: Thu, 04 Jan 2024 08:37:29 +0000
Message-ID: <278663.patch.a8843e952702@nixpkgs.nixlore.dev>
In-Reply-To: <278663@nixpkgs.nixlore.dev>
References: <278663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278663/commits/a8843e952702d7b91d911a96fba68213b8d17ad7
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

include libffi dependecy for this
---
 pkgs/development/lisp-modules/ql.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 595e08dd6a94..261b74d6143f 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -283,6 +283,13 @@ let
     vk = super.vk.overrideLispAttrs (o: {
       nativeLibs = [ pkgs.vulkan-loader ];
     });
+    cl-autowrap = super.cl-autowrap.overrideLispAttrs (o: {
+      asds = [ "cl-autowrap" "cl-plus-c" ];
+      systems = [ "cl-autowrap" "cl-autowrap/libffi" "cl-plus-c" ];
+      nativeLibs = [ pkgs.libffi ];
+      propagatedBuildInputs = [ pkgs.c2ffiHook ];
+    });
+    cl-plus-c = self.cl-autowrap;
   });
 
   qlpkgs =
