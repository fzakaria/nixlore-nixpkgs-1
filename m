From: "petrosagg" <petrosagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: 0.17.0 -> 0.84.0
Date: Tue, 23 Jan 2024 20:48:27 +0000
Message-ID: <282699.c1906893433@nixpkgs.nixlore.dev>
In-Reply-To: <282699@nixpkgs.nixlore.dev>
References: <282699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282699#issuecomment-1906893433
X-GitHub-Login: petrosagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I spent some more time on this. Here is the diff that will build the required binaries correctly although I only tried with `doCheck = false;`. You might need to adjust a few tests if you set that to true

```diff
diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
index b9c22fec98ea..f4bba8365494 100644
--- a/pkgs/servers/sql/materialize/default.nix
+++ b/pkgs/servers/sql/materialize/default.nix
@@ -13,7 +13,6 @@
 , pkg-config
 , protobuf
 , libclang
-, rocksdb
 , rdkafka
 }:
 
@@ -25,16 +24,20 @@ let
       inherit hash;
     };
 
-    static = "./src/http/static";
-    cssVendor = "./src/http/static/css/vendor";
-    jsProdVendor = "./src/http/static/js/vendor";
-    jsDevVendor = "./src/http/static-dev/js/vendor";
-
     files = with args; [
-      { src = js_prod_file; dst = "${jsProdVendor}/${name}.js"; }
-      { src = js_dev_file;  dst = "${jsDevVendor}/${name}.js"; }
-    ] ++ lib.optional (args ? css_file) { src = css_file; dst = "${cssVendor}/${name}.css"; }
-      ++ lib.optional (args ? extra_file) { src = extra_file.src; dst = "${static}/${extra_file.dst}"; };
+      { src = js_prod_file; dst = "./src/environmentd/src/http/static/js/vendor/${name}.js"; }
+      { src = js_prod_file; dst = "./src/prof-http/src/http/static/js/vendor/${name}.js"; }
+      { src = js_dev_file;  dst = "./src/environmentd/src/http/static-dev/js/vendor/${name}.js"; }
+      { src = js_dev_file;  dst = "./src/prof-http/src/http/static-dev/js/vendor/${name}.js"; }
+    ]
+    ++ lib.optionals (args ? css_file) [
+      { src = css_file; dst = "./src/environmentd/src/http/static/css/vendor/${name}.css"; }
+      { src = css_file; dst = "./src/prof-http/src/http/static/css/vendor/${name}.css"; }
+    ]
+    ++ lib.optionals (args ? extra_file) [
+      { src = extra_file.src; dst = "./src/environmentd/src/http/static/${extra_file.dst}"; }
+      { src = extra_file.src; dst = "./src/prof-http/src/http/static/${extra_file.dst}"; }
+    ];
   in
     lib.concatStringsSep "\n" (lib.forEach files ({src, dst}: ''
       mkdir -p "${dirOf dst}"
@@ -69,8 +72,6 @@ rustPlatform.buildRustPackage rec {
   env.PROTOC = "${protobuf}/bin/protoc";
   env.PROTOC_INCLUDE = "${protobuf}/include";
   env.LIBCLANG_PATH = "${libclang.lib}/lib";
-  env.ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
-  env.ROCKSDB_LIB_DIR = "${rocksdb}/lib";
   # needed to dynamically link rdkafka
   env.CARGO_FEATURE_DYNAMIC_LINKING=1;
 
@@ -122,8 +123,7 @@ rustPlatform.buildRustPackage rec {
     "--skip test_tls"
   ];
 
-
-  cargoBuildFlags = [ "--bin mz" ];
+  cargoBuildFlags = [ "--bin environmentd --bin clusterd" ];
 
   postInstall = ''
     install --mode=444 -D ./misc/dist/materialized.service $out/etc/systemd/system/materialized.service
```
