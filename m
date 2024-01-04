From: "Robert Glossop" <robgssp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sbclPackages.cl-autowrap: bake in c2ffi path
Date: Thu, 04 Jan 2024 08:37:30 +0000
Message-ID: <278663.patch.7d88d6d57c1a@nixpkgs.nixlore.dev>
In-Reply-To: <278663@nixpkgs.nixlore.dev>
References: <278663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278663/commits/7d88d6d57c1a14ecb64bfc517fe9dc51c797903d
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/cl-autowrap-c2ffi-path.patch            | 13 +++++++++++++
 pkgs/development/lisp-modules/ql.nix                |  6 ++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/lisp-modules/patches/cl-autowrap-c2ffi-path.patch

diff --git a/pkgs/development/lisp-modules/patches/cl-autowrap-c2ffi-path.patch b/pkgs/development/lisp-modules/patches/cl-autowrap-c2ffi-path.patch
new file mode 100644
index 000000000000..bb927123ad45
--- /dev/null
+++ b/pkgs/development/lisp-modules/patches/cl-autowrap-c2ffi-path.patch
@@ -0,0 +1,13 @@
+diff --git a/autowrap/c2ffi.lisp b/autowrap/c2ffi.lisp
+index f24fb88..0aa9edd 100644
+--- a/autowrap/c2ffi.lisp
++++ b/autowrap/c2ffi.lisp
+@@ -60,7 +60,7 @@
+ 
+  ;; c2ffi
+ 
+-(defvar *c2ffi-program* "c2ffi")
++(defvar *c2ffi-program* "@c2ffi@")
+ 
+ (defvar *trace-c2ffi* nil)
+ 
diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 261b74d6143f..455bfc050a40 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -288,6 +288,12 @@ let
       systems = [ "cl-autowrap" "cl-autowrap/libffi" "cl-plus-c" ];
       nativeLibs = [ pkgs.libffi ];
       propagatedBuildInputs = [ pkgs.c2ffiHook ];
+      patches = [
+        (pkgs.substituteAll {
+          src = ./patches/cl-autowrap-c2ffi-path.patch;
+          c2ffi = "${pkgs.c2ffi}/bin/c2ffi";
+        })
+      ];
     });
     cl-plus-c = self.cl-autowrap;
   });
