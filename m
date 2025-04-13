From: "c3n21" <nonno.felice69uwu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] verdaccio: init at version 6.1.2
Date: Sun, 13 Apr 2025 20:36:17 +0000
Message-ID: <398441.patch.35d493484790@nixpkgs.nixlore.dev>
In-Reply-To: <398441@nixpkgs.nixlore.dev>
References: <398441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398441/commits/35d4934847909ca31afafc99757b34fc56fb1916
X-GitHub-Login: c3n21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verdaccio/package.nix | 65 +++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ve/verdaccio/package.nix

diff --git a/pkgs/by-name/ve/verdaccio/package.nix b/pkgs/by-name/ve/verdaccio/package.nix
new file mode 100644
index 000000000000..5b1bebe06387
--- /dev/null
+++ b/pkgs/by-name/ve/verdaccio/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  yarn-berry_3,
+  makeWrapper,
+}:
+let
+  yarn-berry = yarn-berry_3;
+in
+
+stdenv.mkDerivation (finalAttrs: rec {
+  pname = "verdaccio";
+  version = "6.1.2";
+
+  src = fetchFromGitHub {
+    owner = "verdaccio";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-EssvN5HtGI5Hmw4EXetj5nzrkBZAAJGgOx09dlYJzhI=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    yarn-berry
+    yarn-berry.yarnBerryConfigHook
+  ];
+
+  offlineCache = yarn-berry.fetchYarnBerryDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-jzkmDxQtIFMa1LIPcvKKsXIItPntgXTavoWhd5eZWyQ=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn install
+    yarn run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share
+    cp -r . $out/share/verdaccio
+
+     # PnP based packages need `yarn node` instead of `node` to run binaries
+    makeWrapper ${lib.getExe yarn-berry} "$out/bin/verdaccio" \
+      --chdir "$out/share/verdaccio" \
+      --add-flags "node ./bin/verdaccio"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A simple, zero-config-required local private npm registry";
+    longDescription = ''
+      Verdaccio is a simple, zero-config-required local private npm registry. No need for an entire database just to get started! Verdaccio comes out of the box with its own tiny database, and the ability to proxy other registries (eg. npmjs.org), caching the downloaded modules along the way. For those looking to extend their storage capabilities, Verdaccio supports various community-made plugins to hook into services such as Amazon's s3, Google Cloud Storage or create your own plugin.
+    '';
+    homepage = "https://verdaccio.org";
+    license = licenses.mit;
+  };
+})
