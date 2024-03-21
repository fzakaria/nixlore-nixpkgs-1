From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] linkwarden: init at 2.7.1
Date: Thu, 21 Mar 2024 04:52:58 +0000
Message-ID: <297619.patch.b1e25095f3da@nixpkgs.nixlore.dev>
In-Reply-To: <297619@nixpkgs.nixlore.dev>
References: <297619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297619/commits/b1e25095f3da1685ad53dd31f14f5fa98d4c1a7c
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linkwarden/package.nix | 67 ++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/li/linkwarden/package.nix

diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
new file mode 100644
index 000000000000..3dc0d26e57dd
--- /dev/null
+++ b/pkgs/by-name/li/linkwarden/package.nix
@@ -0,0 +1,67 @@
+{ lib
+, fetchFromGitHub
+, mkYarnPackage
+, nodePackages
+, openssl
+, prisma-engines
+, python3
+, nodejs
+, ...
+}:
+mkYarnPackage rec {
+  pname = "linkwarden";
+  version = "2.7.1";
+  # yarnFlags = [ "--production=false" ];
+
+  # nativeBuildInputs = [nodePackages.node-gyp]; # needed for bcrypt
+  extraBuildInputs = [
+    nodePackages.prisma
+    prisma-engines
+    openssl
+  ];
+  src = fetchFromGitHub {
+    owner = "linkwarden";
+    repo = "linkwarden";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-J93vfpvg8pYt+cw2jpt33JLNTA3LFxdvPmVEeLs177Q=";
+  };
+  pkgConfig = {
+    bcrypt = {
+      nativeBuildInputs = [ nodePackages.node-gyp nodePackages.node-gyp-build nodePackages.node-pre-gyp nodejs python3 ];
+      postInstall = ''
+        yarn --offline run install --nodedir=${nodejs}
+      '';
+    };
+  };
+  doDist = false;
+  configurePhase = ''
+    cp -r $node_modules node_modules
+    chmod +w node_modules
+    export PRISMA_MIGRATION_ENGINE_BINARY="${prisma-engines}/bin/migration-engine"
+    export PRISMA_QUERY_ENGINE_BINARY="${prisma-engines}/bin/query-engine"
+    export PRISMA_QUERY_ENGINE_LIBRARY="${prisma-engines}/lib/libquery_engine.node"
+    export PRISMA_INTROSPECTION_ENGINE_BINARY="${prisma-engines}/bin/introspection-engine"
+    export PRISMA_FMT_BINARY="${prisma-engines}/bin/prisma-fmt"
+    prisma generate
+  '';
+  buildPhase = ''
+    runHook preBuild
+    yarn --offline run build
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r . $out
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Self-hosted collaborative bookmark manager to collect, organize, and preserve webpages and articles";
+    downloadPage = "https://github.com/linkwarden/linkwarden/releases";
+    homepage = "https://linkwarden.app/";
+    license = lib.licenses.agpl3;
+    maintainers = [ lib.maintainers.ericthemagician ];
+  };
+}
