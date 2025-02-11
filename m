From: "Pierre-Etienne Meunier" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.defaultCrateOverrides: adding native support for PyO3 and mlua-sys
Date: Tue, 11 Feb 2025 13:16:40 +0000
Message-ID: <381161.patch.e20c3fa0a88e@nixpkgs.nixlore.dev>
In-Reply-To: <381161@nixpkgs.nixlore.dev>
References: <381161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381161/commits/e20c3fa0a88e5a9fabd4e10c8e169362bbe222fc
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/default-crate-overrides.nix          | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index 407f7e652c38..87a3cceaa238 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -30,6 +30,12 @@
 , libtool
 , linux-pam
 , llvmPackages
+, luajit
+, luau
+, lua5_1
+, lua5_2
+, lua5_3
+, lua5_4
 , nettle
 , openssl
 , pango
@@ -229,6 +235,32 @@ in
     buildInputs = [ webkitgtk_4_1 ];
   };
 
+  mlua-sys = attrs:
+    let hasLuajit = builtins.elem "luajit" attrs.features;
+        hasLuau = builtins.elem "luau" attrs.features;
+        hasLua51 = builtins.elem "lua51" attrs.features;
+        hasLua52 = builtins.elem "lua52" attrs.features;
+        hasLua53 = builtins.elem "lua53" attrs.features;
+        hasLua54 = builtins.elem "lua54" attrs.features;
+    in
+      {
+        # `crate2nix` may enable the "vendored" feature if not run
+        # with the proper Lua packages in the path. This is especially
+        # likely to happen on the first run, when we haven't generated
+        # the Cargo.nix to import these in the scope. Therefore, we
+        # choose to disable the feature by default, as it can still be
+        # overriden by consumers of these overrides.
+        features = lib.lists.filter (k: k != "vendored") attrs.features;
+        nativeBuildInputs = [ pkg-config ];
+        buildInputs =
+          lib.optional hasLuajit luajit ++
+          lib.optional hasLuau luau ++
+          lib.optional hasLua51 lua5_1 ++
+          lib.optional hasLua52 lua5_2 ++
+          lib.optional hasLua53 lua5_3 ++
+          lib.optional hasLua54 lua5_4;
+      };
+
   nettle-sys = attrs: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ nettle clang ];
@@ -270,6 +302,11 @@ in
     nativeBuildInputs = [ protobuf ];
   };
 
+  pyo3 = attrs: {
+    nativeBuildInputs = [ pkg-config ];
+    extraLinkFlags = [ "-L${python3}/lib" "-l${python3.libPrefix}" ];
+  };
+
   rdkafka-sys = attr: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ rdkafka ];
