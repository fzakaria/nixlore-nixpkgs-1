From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] anytype-heart: move to toplevel
Date: Tue, 25 Mar 2025 16:30:50 +0000
Message-ID: <393125.patch.b992b1742852@nixpkgs.nixlore.dev>
In-Reply-To: <393125@nixpkgs.nixlore.dev>
References: <393125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393125/commits/b992b1742852537f9669c303eba2b6df70e6ca94
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anytype-heart/package.nix     | 90 +++++++++++++++++++
 .../an/anytype/anytype-heart/default.nix      | 90 -------------------
 pkgs/by-name/an/anytype/package.nix           |  3 +-
 3 files changed, 91 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/by-name/an/anytype-heart/package.nix
 delete mode 100644 pkgs/by-name/an/anytype/anytype-heart/default.nix

diff --git a/pkgs/by-name/an/anytype-heart/package.nix b/pkgs/by-name/an/anytype-heart/package.nix
new file mode 100644
index 000000000000..7ce887fae541
--- /dev/null
+++ b/pkgs/by-name/an/anytype-heart/package.nix
@@ -0,0 +1,90 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  protoc-gen-grpc-web,
+  protoc-gen-js,
+  protobuf,
+  tantivy-go,
+}:
+
+let
+  pname = "anytype-heart";
+  version = "0.39.11";
+  src = fetchFromGitHub {
+    owner = "anyproto";
+    repo = "anytype-heart";
+    tag = "v${version}";
+    hash = "sha256-+H63bc4aJPERfclzKh4E3uYEEwNycLfe0BCPSlilqCc=";
+  };
+
+  arch =
+    {
+      # https://github.com/anyproto/anytype-heart/blob/f33a6b09e9e4e597f8ddf845fc4d6fe2ef335622/pkg/lib/localstore/ftsearch/ftsearchtantivy.go#L3
+      x86_64-linux = "linux-amd64-musl";
+      aarch64-linux = "linux-arm64-musl";
+      x86_64-darwin = "darwin-amd64";
+      aarch64-darwin = "darwin-arm64";
+    }
+    .${stdenv.hostPlatform.system}
+      or (throw "anytype-heart not supported on ${stdenv.hostPlatform.system}");
+
+in
+buildGoModule {
+  inherit pname version src;
+
+  vendorHash = "sha256-fbZ1DiRcD9dnS8e7BMrKPYApqZmQbaH6DsSSO1knDmo=";
+
+  subPackages = [ "cmd/grpcserver" ];
+  tags = [
+    "nosigar"
+    "nowatchdog"
+  ];
+
+  env.CGO_ENABLED = 1;
+  proxyVendor = true;
+
+  nativeBuildInputs = [
+    protoc-gen-grpc-web
+    protoc-gen-js
+    protobuf
+  ];
+
+  preBuild = ''
+    mkdir -p deps/libs/${arch}
+    cp ${tantivy-go}/lib/libtantivy_go.a deps/libs/${arch}
+  '';
+
+  postBuild = ''
+    protoc -I ./  --js_out=import_style=commonjs,binary:./dist/js/pb pb/protos/service/*.proto pb/protos/*.proto pkg/lib/pb/model/protos/*.proto
+    protoc -I ./  --grpc-web_out=import_style=commonjs+dts,mode=grpcwebtext:./dist/js/pb pb/protos/service/*.proto pb/protos/*.proto pkg/lib/pb/model/protos/*.proto
+  '';
+
+  postInstall = ''
+    mv $out/bin/grpcserver $out/bin/anytypeHelper
+    mkdir -p $out/lib
+    cp -r dist/js/pb/* $out/lib
+    cp -r dist/js/pb/* $out/lib
+
+    mkdir -p $out/lib/json/generated
+    cp pkg/lib/bundle/system*.json $out/lib/json/generated
+    cp pkg/lib/bundle/internal*.json $out/lib/json/generated
+
+    mkdir -p $out/share
+    cp LICENSE.md $out/share
+  '';
+
+  meta = {
+    description = "Shared library for Anytype clients";
+    homepage = "https://anytype.io/";
+    license = lib.licenses.unfreeRedistributable;
+    maintainers = with lib.maintainers; [ autrimpo ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+  };
+}
diff --git a/pkgs/by-name/an/anytype/anytype-heart/default.nix b/pkgs/by-name/an/anytype/anytype-heart/default.nix
deleted file mode 100644
index 7ce887fae541..000000000000
--- a/pkgs/by-name/an/anytype/anytype-heart/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-  protoc-gen-grpc-web,
-  protoc-gen-js,
-  protobuf,
-  tantivy-go,
-}:
-
-let
-  pname = "anytype-heart";
-  version = "0.39.11";
-  src = fetchFromGitHub {
-    owner = "anyproto";
-    repo = "anytype-heart";
-    tag = "v${version}";
-    hash = "sha256-+H63bc4aJPERfclzKh4E3uYEEwNycLfe0BCPSlilqCc=";
-  };
-
-  arch =
-    {
-      # https://github.com/anyproto/anytype-heart/blob/f33a6b09e9e4e597f8ddf845fc4d6fe2ef335622/pkg/lib/localstore/ftsearch/ftsearchtantivy.go#L3
-      x86_64-linux = "linux-amd64-musl";
-      aarch64-linux = "linux-arm64-musl";
-      x86_64-darwin = "darwin-amd64";
-      aarch64-darwin = "darwin-arm64";
-    }
-    .${stdenv.hostPlatform.system}
-      or (throw "anytype-heart not supported on ${stdenv.hostPlatform.system}");
-
-in
-buildGoModule {
-  inherit pname version src;
-
-  vendorHash = "sha256-fbZ1DiRcD9dnS8e7BMrKPYApqZmQbaH6DsSSO1knDmo=";
-
-  subPackages = [ "cmd/grpcserver" ];
-  tags = [
-    "nosigar"
-    "nowatchdog"
-  ];
-
-  env.CGO_ENABLED = 1;
-  proxyVendor = true;
-
-  nativeBuildInputs = [
-    protoc-gen-grpc-web
-    protoc-gen-js
-    protobuf
-  ];
-
-  preBuild = ''
-    mkdir -p deps/libs/${arch}
-    cp ${tantivy-go}/lib/libtantivy_go.a deps/libs/${arch}
-  '';
-
-  postBuild = ''
-    protoc -I ./  --js_out=import_style=commonjs,binary:./dist/js/pb pb/protos/service/*.proto pb/protos/*.proto pkg/lib/pb/model/protos/*.proto
-    protoc -I ./  --grpc-web_out=import_style=commonjs+dts,mode=grpcwebtext:./dist/js/pb pb/protos/service/*.proto pb/protos/*.proto pkg/lib/pb/model/protos/*.proto
-  '';
-
-  postInstall = ''
-    mv $out/bin/grpcserver $out/bin/anytypeHelper
-    mkdir -p $out/lib
-    cp -r dist/js/pb/* $out/lib
-    cp -r dist/js/pb/* $out/lib
-
-    mkdir -p $out/lib/json/generated
-    cp pkg/lib/bundle/system*.json $out/lib/json/generated
-    cp pkg/lib/bundle/internal*.json $out/lib/json/generated
-
-    mkdir -p $out/share
-    cp LICENSE.md $out/share
-  '';
-
-  meta = {
-    description = "Shared library for Anytype clients";
-    homepage = "https://anytype.io/";
-    license = lib.licenses.unfreeRedistributable;
-    maintainers = with lib.maintainers; [ autrimpo ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "x86_64-darwin"
-      "aarch64-darwin"
-    ];
-  };
-}
diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index d1b95e425f1c..ddfdd44db8b6 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  callPackage,
   runCommand,
   fetchFromGitHub,
   buildNpmPackage,
   pkg-config,
+  anytype-heart,
   libsecret,
   electron,
   makeDesktopItem,
@@ -14,7 +14,6 @@
 }:
 
 let
-  anytype-heart = callPackage ./anytype-heart { };
   pname = "anytype";
   version = "0.45.3";
 
