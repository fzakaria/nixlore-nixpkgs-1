From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shaka-packager: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:14:24 +0000
Message-ID: <601304.patch.d0158380d3f6@nixpkgs.nixlore.dev>
In-Reply-To: <601304@nixpkgs.nixlore.dev>
References: <601304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601304/commits/d0158380d3f66d20f2fea7ea3204cadb87a9f11b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shaka-packager/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sh/shaka-packager/package.nix b/pkgs/by-name/sh/shaka-packager/package.nix
index 81b2310eb9df..9fbe5b872323 100644
--- a/pkgs/by-name/sh/shaka-packager/package.nix
+++ b/pkgs/by-name/sh/shaka-packager/package.nix
@@ -31,6 +31,12 @@ let
   protobuf' = protobuf.override {
     abseil-cpp = abseil-cpp';
   };
+  pythonEnv = python3.withPackages (ps: [
+    # As we remove the vendored protobuf in our patch,
+    # we must re-add it to the python package used for
+    # pssh_box.py.
+    ps.protobuf
+  ]);
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "shaka-packager";
@@ -43,18 +49,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-jQ+xY4j/k3ucmKnRxvj0R5h+lWux1/AyZwKe1+XQXvk=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     ninja
+    pythonEnv # Build scripts and google.protobuf check
   ];
 
   buildInputs = [
-    (python3.withPackages (ps: [
-      # As we remove the vendored protobuf in our patch,
-      # we must re-add it to the python package used for
-      # pssh_box.py.
-      ps.protobuf
-    ]))
+    pythonEnv # Shebang of pssh-box.py
     abseil-cpp'
     curl
     gtest
