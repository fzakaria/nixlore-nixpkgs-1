From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kapacitor: move to by-name; nixfmt
Date: Fri, 27 Sep 2024 14:21:51 +0000
Message-ID: <344895.patch.0adffe3ffd29@nixpkgs.nixlore.dev>
In-Reply-To: <344895@nixpkgs.nixlore.dev>
References: <344895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344895/commits/0adffe3ffd2993f9a4c6cf49ee842d792699c6d8
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-linting-error-on-unneeded-clone.patch |  13 ++
 pkgs/by-name/ka/kapacitor/package.nix         | 115 ++++++++++++++++++
 pkgs/servers/monitoring/kapacitor/default.nix | 109 -----------------
 .../fix-linting-error-on-unneeded-clone.patch |  13 --
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 128 insertions(+), 124 deletions(-)
 create mode 100644 pkgs/by-name/ka/kapacitor/fix-linting-error-on-unneeded-clone.patch
 create mode 100644 pkgs/by-name/ka/kapacitor/package.nix
 delete mode 100644 pkgs/servers/monitoring/kapacitor/default.nix
 delete mode 100644 pkgs/servers/monitoring/kapacitor/fix-linting-error-on-unneeded-clone.patch

diff --git a/pkgs/by-name/ka/kapacitor/fix-linting-error-on-unneeded-clone.patch b/pkgs/by-name/ka/kapacitor/fix-linting-error-on-unneeded-clone.patch
new file mode 100644
index 000000000000..23391f0f4f38
--- /dev/null
+++ b/pkgs/by-name/ka/kapacitor/fix-linting-error-on-unneeded-clone.patch
@@ -0,0 +1,13 @@
+diff --git a/flux-core/src/semantic/flatbuffers/types.rs b/flux-core/src/semantic/flatbuffers/types.rs
+index c3eecf06..9baf4070 100644
+--- a/flux-core/src/semantic/flatbuffers/types.rs
++++ b/flux-core/src/semantic/flatbuffers/types.rs
+@@ -715,7 +715,7 @@ mod tests {
+
+     fn test_serde(expr: &'static str) {
+         // let want = parser::parse(expr).unwrap();
+-        let mut p = parser::Parser::new(expr.clone());
++        let mut p = parser::Parser::new(expr);
+
+         let typ_expr = p.parse_type_expression();
+         if let Err(err) = ast::check::check(ast::walk::Node::TypeExpression(&typ_expr)) {
diff --git a/pkgs/by-name/ka/kapacitor/package.nix b/pkgs/by-name/ka/kapacitor/package.nix
new file mode 100644
index 000000000000..de62e86a95d9
--- /dev/null
+++ b/pkgs/by-name/ka/kapacitor/package.nix
@@ -0,0 +1,115 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchpatch,
+  libiconv,
+  buildGoModule,
+  pkg-config,
+}:
+
+let
+  libflux_version = "0.171.0";
+  flux = rustPlatform.buildRustPackage rec {
+    pname = "libflux";
+    version = "${libflux_version}";
+    src = fetchFromGitHub {
+      owner = "influxdata";
+      repo = "flux";
+      rev = "refs/tags/v${libflux_version}";
+      hash = "sha256-v9MUR+PcxAus91FiHYrMN9MbNOTWewh7MT6/t/QWQcM=";
+    };
+    patches = [
+      # This fixes a linting error due to an unneeded call to `.clone()`
+      # that gets enforced by a strict `deny(warnings)` build config.
+      # This is already fixed with newer versions of `libflux`, but it
+      # has been changed in a giant commit with a lot of autmated changes:
+      # https://github.com/influxdata/flux/commit/e7f7023848929e16ad5bd3b41d217847bd4fd72b#diff-96572e971d9e19b54290a434debbf7db054b21c9ce19035159542756ffb8ab87
+      #
+      # Can be removed as soon as kapacitor depends on a newer version of `libflux`, cf:
+      # https://github.com/influxdata/kapacitor/blob/v1.7.0/go.mod#L26
+      ./fix-linting-error-on-unneeded-clone.patch
+
+      # https://github.com/influxdata/flux/pull/5273
+      # fix compile error with Rust 1.64
+      (fetchpatch {
+        url = "https://github.com/influxdata/flux/commit/20ca62138a0669f2760dd469ca41fc333e04b8f2.patch";
+        stripLen = 2;
+        extraPrefix = "";
+        hash = "sha256-Fb4CuH9ZvrPha249dmLLI8MqSNQRKqKPxPbw2pjqwfY=";
+      })
+    ];
+    sourceRoot = "${src.name}/libflux";
+    cargoHash = "sha256-oAMoGGdR0QEjSzZ0/J5J9s/ekSlryCcRBSo5N2r70Ko=";
+    nativeBuildInputs = [ rustPlatform.bindgenHook ];
+    buildInputs = lib.optional stdenv.hostPlatform.isDarwin libiconv;
+    pkgcfg = ''
+      Name: flux
+      Version: v${libflux_version}
+      Description: Library for the InfluxData Flux engine
+      Cflags: -I/out/include
+      Libs: -L/out/lib -lflux -lpthread
+    '';
+    passAsFile = [ "pkgcfg" ];
+    postInstall =
+      ''
+        mkdir -p $out/include $out/pkgconfig
+        cp -r $NIX_BUILD_TOP/source/libflux/include/influxdata $out/include
+        substitute $pkgcfgPath $out/pkgconfig/flux.pc \
+          --replace /out $out
+      ''
+      + lib.optionalString stdenv.hostPlatform.isDarwin ''
+        install_name_tool -id $out/lib/libflux.dylib $out/lib/libflux.dylib
+      '';
+  };
+in
+buildGoModule rec {
+  pname = "kapacitor";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "influxdata";
+    repo = "kapacitor";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-vDluZZrct1x+OMVU8MNO56YBZq7JNlpW68alOrAGYSM=";
+  };
+
+  vendorHash = "sha256-OX4QAthg15lwMyhOPyLTS++CMvGI5Um+FSd025PhW3E=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  PKG_CONFIG_PATH = "${flux}/pkgconfig";
+
+  # Check that libflux is at the right version
+  preBuild = ''
+    flux_ver=$(grep github.com/influxdata/flux go.mod | awk '{print $2}')
+    if [ "$flux_ver" != "v${libflux_version}" ]; then
+      echo "go.mod wants libflux $flux_ver, but nix derivation provides ${libflux_version}"
+      exit 1
+    fi
+  '';
+
+  # Remove failing server tests
+  preCheck = ''
+    rm server/server_test.go
+  '';
+
+  # Tests start http servers which need to bind to local addresses,
+  # but that fails in the Darwin sandbox by default unless this option is turned on
+  # Error is: panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
+  # See also https://github.com/NixOS/nix/pull/1646
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Open source framework for processing, monitoring, and alerting on time series data";
+    homepage = "https://influxdata.com/time-series-platform/kapacitor/";
+    downloadPage = "https://github.com/influxdata/kapacitor/releases";
+    license = lib.licenses.mit;
+    changelog = "https://github.com/influxdata/kapacitor/blob/master/CHANGELOG.md";
+    maintainers = with lib.maintainers; [
+      offline
+      totoroot
+    ];
+  };
+}
diff --git a/pkgs/servers/monitoring/kapacitor/default.nix b/pkgs/servers/monitoring/kapacitor/default.nix
deleted file mode 100644
index 76048222edb7..000000000000
--- a/pkgs/servers/monitoring/kapacitor/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{ stdenv
-, lib
-, rustPlatform
-, fetchFromGitHub
-, fetchpatch
-, libiconv
-, buildGoModule
-, pkg-config
-}:
-
-let
-  libflux_version = "0.171.0";
-  flux = rustPlatform.buildRustPackage rec {
-    pname = "libflux";
-    version = "v${libflux_version}";
-    src = fetchFromGitHub {
-      owner = "influxdata";
-      repo = "flux";
-      rev = "v${libflux_version}";
-      hash = "sha256-v9MUR+PcxAus91FiHYrMN9MbNOTWewh7MT6/t/QWQcM=";
-    };
-    patches = [
-      # This fixes a linting error due to an unneeded call to `.clone()`
-      # that gets enforced by a strict `deny(warnings)` build config.
-      # This is already fixed with newer versions of `libflux`, but it
-      # has been changed in a giant commit with a lot of autmated changes:
-      # https://github.com/influxdata/flux/commit/e7f7023848929e16ad5bd3b41d217847bd4fd72b#diff-96572e971d9e19b54290a434debbf7db054b21c9ce19035159542756ffb8ab87
-      #
-      # Can be removed as soon as kapacitor depends on a newer version of `libflux`, cf:
-      # https://github.com/influxdata/kapacitor/blob/v1.7.0/go.mod#L26
-      ./fix-linting-error-on-unneeded-clone.patch
-
-      # https://github.com/influxdata/flux/pull/5273
-      # fix compile error with Rust 1.64
-      (fetchpatch {
-        url = "https://github.com/influxdata/flux/commit/20ca62138a0669f2760dd469ca41fc333e04b8f2.patch";
-        stripLen = 2;
-        extraPrefix = "";
-        hash = "sha256-Fb4CuH9ZvrPha249dmLLI8MqSNQRKqKPxPbw2pjqwfY=";
-      })
-    ];
-    sourceRoot = "${src.name}/libflux";
-    cargoHash = "sha256-oAMoGGdR0QEjSzZ0/J5J9s/ekSlryCcRBSo5N2r70Ko=";
-    nativeBuildInputs = [ rustPlatform.bindgenHook ];
-    buildInputs = lib.optional stdenv.hostPlatform.isDarwin libiconv;
-    pkgcfg = ''
-      Name: flux
-      Version: ${libflux_version}
-      Description: Library for the InfluxData Flux engine
-      Cflags: -I/out/include
-      Libs: -L/out/lib -lflux -lpthread
-    '';
-    passAsFile = [ "pkgcfg" ];
-    postInstall = ''
-      mkdir -p $out/include $out/pkgconfig
-      cp -r $NIX_BUILD_TOP/source/libflux/include/influxdata $out/include
-      substitute $pkgcfgPath $out/pkgconfig/flux.pc \
-        --replace /out $out
-    '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      install_name_tool -id $out/lib/libflux.dylib $out/lib/libflux.dylib
-    '';
-  };
-in
-buildGoModule rec {
-  pname = "kapacitor";
-  version = "1.7.0";
-
-  src = fetchFromGitHub {
-    owner = "influxdata";
-    repo = "kapacitor";
-    rev = "v${version}";
-    hash = "sha256-vDluZZrct1x+OMVU8MNO56YBZq7JNlpW68alOrAGYSM=";
-  };
-
-  vendorHash = "sha256-OX4QAthg15lwMyhOPyLTS++CMvGI5Um+FSd025PhW3E=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  PKG_CONFIG_PATH = "${flux}/pkgconfig";
-
-  # Check that libflux is at the right version
-  preBuild = ''
-    flux_ver=$(grep github.com/influxdata/flux go.mod | awk '{print $2}')
-    if [ "$flux_ver" != "v${libflux_version}" ]; then
-      echo "go.mod wants libflux $flux_ver, but nix derivation provides ${libflux_version}"
-      exit 1
-    fi
-  '';
-
-  # Remove failing server tests
-  preCheck = ''
-    rm server/server_test.go
-  '';
-
-  # Tests start http servers which need to bind to local addresses,
-  # but that fails in the Darwin sandbox by default unless this option is turned on
-  # Error is: panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
-  # See also https://github.com/NixOS/nix/pull/1646
-  __darwinAllowLocalNetworking = true;
-
-  meta = with lib; {
-    description = "Open source framework for processing, monitoring, and alerting on time series data";
-    homepage = "https://influxdata.com/time-series-platform/kapacitor/";
-    downloadPage = "https://github.com/influxdata/kapacitor/releases";
-    license = licenses.mit;
-    changelog = "https://github.com/influxdata/kapacitor/blob/master/CHANGELOG.md";
-    maintainers = with maintainers; [ offline totoroot ];
-  };
-}
diff --git a/pkgs/servers/monitoring/kapacitor/fix-linting-error-on-unneeded-clone.patch b/pkgs/servers/monitoring/kapacitor/fix-linting-error-on-unneeded-clone.patch
deleted file mode 100644
index 23391f0f4f38..000000000000
--- a/pkgs/servers/monitoring/kapacitor/fix-linting-error-on-unneeded-clone.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/flux-core/src/semantic/flatbuffers/types.rs b/flux-core/src/semantic/flatbuffers/types.rs
-index c3eecf06..9baf4070 100644
---- a/flux-core/src/semantic/flatbuffers/types.rs
-+++ b/flux-core/src/semantic/flatbuffers/types.rs
-@@ -715,7 +715,7 @@ mod tests {
-
-     fn test_serde(expr: &'static str) {
-         // let want = parser::parse(expr).unwrap();
--        let mut p = parser::Parser::new(expr.clone());
-+        let mut p = parser::Parser::new(expr);
-
-         let typ_expr = p.parse_type_expression();
-         if let Err(err) = ast::check::check(ast::walk::Node::TypeExpression(&typ_expr)) {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f17b22d3023..bc0a8a3fdab0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5265,8 +5265,6 @@ with pkgs;
 
   jwx = callPackage ../tools/security/jwx { } ;
 
-  kapacitor = callPackage ../servers/monitoring/kapacitor { };
-
   karma = callPackage ../servers/monitoring/karma { };
 
   kaldi = callPackage ../tools/audio/kaldi {
