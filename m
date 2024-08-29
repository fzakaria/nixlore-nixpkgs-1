From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calcom: init at 4.4.4
Date: Thu, 29 Aug 2024 15:50:42 +0000
Message-ID: <338213.patch.b7eba974351a@nixpkgs.nixlore.dev>
In-Reply-To: <338213@nixpkgs.nixlore.dev>
References: <338213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338213/commits/b7eba974351a5466d6c06d64492ce1848977049c
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calcom/0001-fonts.patch |  48 +++++++++
 pkgs/by-name/ca/calcom/package.nix      | 137 ++++++++++++++++++++++++
 pkgs/by-name/ca/calcom/yarn.nix         |  34 ++++++
 3 files changed, 219 insertions(+)
 create mode 100644 pkgs/by-name/ca/calcom/0001-fonts.patch
 create mode 100644 pkgs/by-name/ca/calcom/package.nix
 create mode 100644 pkgs/by-name/ca/calcom/yarn.nix

diff --git a/pkgs/by-name/ca/calcom/0001-fonts.patch b/pkgs/by-name/ca/calcom/0001-fonts.patch
new file mode 100644
index 000000000000..8f970769433d
--- /dev/null
+++ b/pkgs/by-name/ca/calcom/0001-fonts.patch
@@ -0,0 +1,48 @@
+diff --git a/apps/web/app/layout.tsx b/apps/web/app/layout.tsx
+index 4781e6102..8a73ef264 100644
+--- a/apps/web/app/layout.tsx
++++ b/apps/web/app/layout.tsx
+@@ -1,5 +1,4 @@
+ import { dir } from "i18next";
+-import { Inter } from "next/font/google";
+ import localFont from "next/font/local";
+ import { headers, cookies } from "next/headers";
+ import React from "react";
+@@ -11,7 +10,12 @@ import { prepareRootMetadata } from "@lib/metadata";
+ 
+ import "../styles/globals.css";
+ 
+-const interFont = Inter({ subsets: ["latin"], variable: "--font-inter", preload: true, display: "swap" });
++const interFont = localFont({
++  src: "../fonts/Inter.ttf",
++  variable: "--font-inter",
++  preload: true,
++  display: "swap",
++});
+ const calFont = localFont({
+   src: "../fonts/CalSans-SemiBold.woff2",
+   variable: "--font-cal",
+diff --git a/apps/web/components/PageWrapper.tsx b/apps/web/components/PageWrapper.tsx
+index 8f74a2fd7..d17c4da22 100644
+--- a/apps/web/components/PageWrapper.tsx
++++ b/apps/web/components/PageWrapper.tsx
+@@ -1,5 +1,4 @@
+ import { DefaultSeo } from "next-seo";
+-import { Inter } from "next/font/google";
+ import localFont from "next/font/local";
+ import Head from "next/head";
+ import Script from "next/script";
+@@ -21,7 +20,12 @@ export interface CalPageWrapper {
+   PageWrapper?: AppProps["Component"]["PageWrapper"];
+ }
+ 
+-const interFont = Inter({ subsets: ["latin"], variable: "--font-inter", preload: true, display: "swap" });
++const interFont = localFont({
++  src: "../fonts/Inter.ttf",
++  variable: "--font-inter",
++  preload: true,
++  display: "swap",
++});
+ const calFont = localFont({
+   src: "../fonts/CalSans-SemiBold.woff2",
+   variable: "--font-cal",
diff --git a/pkgs/by-name/ca/calcom/package.nix b/pkgs/by-name/ca/calcom/package.nix
new file mode 100644
index 000000000000..9b36e801383b
--- /dev/null
+++ b/pkgs/by-name/ca/calcom/package.nix
@@ -0,0 +1,137 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  callPackage,
+  nodejs-slim,
+  yarn-berry,
+  pkg-config,
+  python311,
+  xcbuild,
+  prisma-engines,
+  vips,
+  inter,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "calcom";
+  version = "4.4.4";
+
+  src = fetchFromGitHub {
+    owner = "calcom";
+    repo = "cal.com";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ENOw6WJH28e8fkvAmnT7DrpFQvF71cinePtcqaeGwpc=";
+  };
+
+  patches = [
+    ./0001-fonts.patch
+  ];
+
+  yarnOfflineCache = callPackage ./yarn.nix {
+    inherit (finalAttrs) src;
+    hash = "sha256-pUOX9l8eR4PMjWRDYrQqJL9jD1IpPG7U48HShn3IQGA=";
+  };
+
+  nativeBuildInputs = [
+    nodejs-slim
+    yarn-berry
+    pkg-config
+    python311
+    makeWrapper
+  ] ++ lib.optional stdenv.isDarwin xcbuild;
+  buildInputs = [ vips ];
+
+  env = {
+    npm_config_nodedir = nodejs-slim;
+    YARN_ENABLE_TELEMETRY = "0";
+    NODE_ENV = "production";
+    BUILD_STANDALONE = "true";
+
+    PRISMA_SCHEMA_ENGINE_BINARY = "${prisma-engines}/bin/schema-engine";
+    PRISMA_QUERY_ENGINE_BINARY = "${prisma-engines}/bin/query-engine";
+    PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines}/lib/libquery_engine.node";
+    PRISMA_GENERATE_SKIP_AUTOINSTALL = "1";
+    PRISMA_SKIP_POSTINSTALL_GENERATE = "1";
+
+    NEXT_PUBLIC_WEBAPP_URL = "http://NEXT_PUBLIC_WEBAPP_URL_PLACEHOLDER";
+    NEXT_PUBLIC_API_V2_URL = "http://localhost:5555/api/v2";
+
+    #   - NEXTAUTH
+    # @see: https://github.com/calendso/calendso/issues/263
+    # @see: https://next-auth.js.org/configuration/options#nextauth_url
+    # Required for Vercel hosting - set NEXTAUTH_URL to equal your NEXT_PUBLIC_WEBAPP_URL
+    NEXTAUTH_URL = "http://localhost:3000";
+    # @see: https://next-auth.js.org/configuration/options#nextauth_secret
+    # You can use: `openssl rand -base64 32` to generate one
+    NEXTAUTH_SECRET = "secret";
+    # Used for cross-domain cookie authentication
+    NEXTAUTH_COOKIE_DOMAIN = "";
+
+    # Set this to '1' if you don't want Cal to collect anonymous usage
+    CALCOM_TELEMETRY_DISABLED = "1";
+
+    # Application Key for symmetric encryption and decryption
+    # must be 32 bytes for AES256 encryption algorithm
+    # You can use: `openssl rand -base64 32` to generate one
+    CALENDSO_ENCRYPTION_KEY = "secret";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    export HOME=$(mktemp -d)
+    cache="$(yarn config get cacheFolder)"
+    ln -s $yarnOfflineCache $cache
+
+    yarn install --immutable --immutable-cache --inline-builds
+
+    patchShebangs node_modules
+
+    # Ensure we only include the parts covered by the AGPL,
+    # see https://github.com/calcom/cal.com/blob/main/LICENSE
+    # Must happen after `yarn install` so the lockfile matches
+    # TODO: this involves a lot of parts to manually remove imports to these...
+    # not sure how feasible this is
+    #rm -rf packages/features/ee
+    #rm -rf apps/api/v2/src/ee
+
+    # Replace the googleapis.com Inter font with a local copy from nixpkgs
+    cp "${inter}/share/fonts/truetype/InterVariable.ttf" apps/web/fonts/Inter.ttf
+
+    yarn --cwd packages/embeds/embed-core workspace @calcom/embed-core run build
+    yarn --cwd apps/web workspace @calcom/web run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share}
+    target=$out/share/calcom
+
+    mv apps/web/.next/standalone $target
+    mv apps/web/.next/static $target/apps/web/.next/static
+    rm -rf $target/apps/web/public
+    mv apps/web/public $target/apps/web/public
+
+    makeWrapper "${lib.getExe nodejs-slim}" "$out/bin/calcom" \
+      --add-flags "$target/apps/web/server.js" \
+      --set PRISMA_SCHEMA_ENGINE_BINARY ${prisma-engines}/bin/schema-engine \
+      --set PRISMA_QUERY_ENGINE_BINARY ${prisma-engines}/bin/query-engine \
+      --set PRISMA_QUERY_ENGINE_LIBRARY ${lib.getLib prisma-engines}/lib/libquery_engine.node
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A scheduling tool that lets you control your own data, workflow, and appearance";
+    homepage = "https://github.com/calcom/cal.com";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ niklaskorz ];
+    mainProgram = "calcom";
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ca/calcom/yarn.nix b/pkgs/by-name/ca/calcom/yarn.nix
new file mode 100644
index 000000000000..c5790c8f0711
--- /dev/null
+++ b/pkgs/by-name/ca/calcom/yarn.nix
@@ -0,0 +1,34 @@
+# Copied from pkgs/servers/mastodon/yarn.nix
+# Should probably become a shared function
+{
+  stdenvNoCC,
+  yarn-berry,
+  cacert,
+  src,
+  hash,
+}:
+stdenvNoCC.mkDerivation {
+  name = "yarn-deps";
+  nativeBuildInputs = [
+    yarn-berry
+    cacert
+  ];
+  inherit src;
+
+  dontInstall = true;
+
+  NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  buildPhase = ''
+    export HOME=$(mktemp -d)
+    export YARN_ENABLE_TELEMETRY=0
+    cache="$(yarn config get cacheFolder)"
+    yarn install --immutable --mode skip-build
+    mkdir -p $out
+    cp -r $cache/* $out/
+  '';
+
+  outputHashAlgo = "sha256";
+  outputHash = hash;
+  outputHashMode = "recursive";
+}
