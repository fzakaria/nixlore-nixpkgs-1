From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.granian: don't force a custom allocator
Date: Thu, 05 Jun 2025 13:19:12 +0000
Message-ID: <414234.c2944288489@nixpkgs.nixlore.dev>
In-Reply-To: <414234@nixpkgs.nixlore.dev>
References: <414234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414234#issuecomment-2944288489
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently testing 
```patch
diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index 6c9b5ceba619..77b5a22cacc4 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -19,6 +19,17 @@
   nix-update-script,
 }:
 
+let
+  rust-jemalloc-sys' = rust-jemalloc-sys.override (old: {
+    jemalloc = old.jemalloc.override {
+      # "libjemalloc.so.2: cannot allocate memory in static TLS block"
+      disableInitExecTls = true;
+    };
+  });
+in
+
+assert builtins.elem "--disable-initial-exec-tls" rust-jemalloc-sys'.configureFlags;
+
 buildPythonPackage rec {
   pname = "granian";
   version = "2.3.2";
@@ -41,20 +52,11 @@ buildPythonPackage rec {
     maturinBuildHook
   ];
 
-  buildInputs = lib.optionals (stdenv.hostPlatform.isAarch64) [
+  buildInputs = [
     # fix "Unsupported system page size" on aarch64-linux with 16k pages
     # https://github.com/NixOS/nixpkgs/issues/410572
-    # only enabled on aarch64 due to https://github.com/NixOS/nixpkgs/pull/410611#issuecomment-2939564567
-    (rust-jemalloc-sys.overrideAttrs (
-      { configureFlags, ... }:
-      {
-        configureFlags = configureFlags ++ [
-          # otherwise import check fails with:
-          # ImportError: {{storeDir}}/lib/libjemalloc.so.2: cannot allocate memory in static TLS block
-          "--disable-initial-exec-tls"
-        ];
-      }
-    ))
+    # Another alternative may be to try `mimalloc`
+    rust-jemalloc-sys'
   ];
 
   dependencies = [
```

but this is also a sound approach
