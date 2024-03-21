From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] wip for linkwarden
Date: Thu, 21 Mar 2024 04:53:01 +0000
Message-ID: <297619.patch.4d0b3bb62263@nixpkgs.nixlore.dev>
In-Reply-To: <297619@nixpkgs.nixlore.dev>
References: <297619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297619/commits/4d0b3bb622636eafd55bef02b8ced2385d1abc7c
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linkwarden/package.nix        | 199 ++++++++++--------
 .../linkwarden/patches/0001.executable.diff   |  13 ++
 2 files changed, 123 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/by-name/li/linkwarden/patches/0001.executable.diff

diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
index e7416d232ff5..fd0b69c06879 100644
--- a/pkgs/by-name/li/linkwarden/package.nix
+++ b/pkgs/by-name/li/linkwarden/package.nix
@@ -10,107 +10,128 @@
   runCommand,
   yarn,
   writeShellScript,
+  writers,
 }:
-mkYarnPackage rec {
-  pname = "linkwarden";
-  version = "2.7.1";
-  # yarnFlags = [ "--production=false" ];
+let
+  linkwarden = mkYarnPackage rec {
+    pname = "linkwarden";
+    version = "2.7.1";
+    # yarnFlags = [ "--production=false" ];
 
-  extraBuildInputs = [
-    nodePackages.prisma
-    prisma-engines
-    openssl
-  ];
-  src = fetchFromGitHub {
-    owner = "linkwarden";
-    repo = "linkwarden";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-J93vfpvg8pYt+cw2jpt33JLNTA3LFxdvPmVEeLs177Q=";
-  };
-  pkgConfig = {
-    bcrypt = {
-      nativeBuildInputs = [
-        nodePackages.node-gyp
-        nodePackages.node-gyp-build
-        nodePackages.node-pre-gyp
-        nodejs
-        python3
-      ];
-      postInstall = ''
-        yarn --offline run install --nodedir=${nodejs}
-      '';
+    extraBuildInputs = [
+      nodePackages.prisma
+      prisma-engines
+      openssl
+    ];
+    src = fetchFromGitHub {
+      owner = "linkwarden";
+      repo = "linkwarden";
+      rev = "refs/tags/v${version}";
+      hash = "sha256-J93vfpvg8pYt+cw2jpt33JLNTA3LFxdvPmVEeLs177Q=";
     };
-  };
-  doDist = false;
-  configurePhase = ''
-    export HOME=$(mktemp -d)
-    cat > .env << EOF
-    NEXTAUTH_SECRET=NIXPKGS_NEXTAUTH_SECRET
-    NEXTAUTH_URL=NIXPKGS_NEXTAUTH_URL
-    DATABASE_URL=postgres://NIXPKGS_DATABASE_URL
-    EOF
-    cp -r $node_modules node_modules
-    chmod +w -R node_modules
-    export PRISMA_MIGRATION_ENGINE_BINARY="${prisma-engines}/bin/schema-engine"
-    export PRISMA_QUERY_ENGINE_BINARY="${prisma-engines}/bin/query-engine"
-    export PRISMA_QUERY_ENGINE_LIBRARY="${prisma-engines}/lib/libquery_engine.node"
-    export PRISMA_INTROSPECTION_ENGINE_BINARY="${prisma-engines}/bin/introspection-engine"
-    export PRISMA_FMT_BINARY="${prisma-engines}/bin/prisma-fmt"
-    prisma generate
-  '';
-  buildPhase = ''
-    runHook preBuild
-    yarn --offline run build
-    runHook postBuild
-  '';
+    patches = [ ./patches/0001.executable.diff ];
+    pkgConfig = {
+      bcrypt = {
+        nativeBuildInputs = [
+          nodePackages.node-gyp
+          nodePackages.node-gyp-build
+          nodePackages.node-pre-gyp
+          nodejs
+          python3
+        ];
+        postInstall = ''
+          yarn --offline run install --nodedir=${nodejs}
+        '';
+      };
+    };
+    doDist = false;
+    configurePhase = ''
+      export HOME=$(mktemp -d)
+      cat > .env << EOF
+      NEXTAUTH_SECRET=NIXPKGS_NEXTAUTH_SECRET
+      NEXTAUTH_URL=NIXPKGS_NEXTAUTH_URL
+      DATABASE_URL=postgres://NIXPKGS_DATABASE_URL
+      EOF
+      cp -r $node_modules node_modules
+      chmod +w -R node_modules
+      export PRISMA_MIGRATION_ENGINE_BINARY="${prisma-engines}/bin/schema-engine"
+      export PRISMA_QUERY_ENGINE_BINARY="${prisma-engines}/bin/query-engine"
+      export PRISMA_QUERY_ENGINE_LIBRARY="${prisma-engines}/lib/libquery_engine.node"
+      export PRISMA_INTROSPECTION_ENGINE_BINARY="${prisma-engines}/bin/introspection-engine"
+      export PRISMA_FMT_BINARY="${prisma-engines}/bin/prisma-fmt"
+      prisma generate
+    '';
+    buildPhase = ''
+      runHook preBuild
+      yarn --offline run build
+      runHook postBuild
+    '';
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out
-    cp -r . $out
-    runHook postInstall
-  '';
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp -r . $out
+      runHook postInstall
+    '';
 
-  passthru.withUserConfiguration =
-    {
-      authUrl,
-      secret ? null,
-      secretFile ? null,
-      databaseURI,
-    }:
-    {
-      preStart =
-        let
-          localSecret = if secret != null then secret else "cat ${secretFile}";
-        in
-        runCommand "${pname}-${version}-preStart" ''
+    passthru.withUserConfiguration =
+      {
+        authUrl,
+        secret ? null,
+        secretFile ? null,
+        databaseURI,
+        dataStoragePath,
+      }:
+      let
+        commonEnvironment = ''
           export PRISMA_MIGRATION_ENGINE_BINARY="${prisma-engines}/bin/schema-engine"
           export PRISMA_QUERY_ENGINE_BINARY="${prisma-engines}/bin/query-engine"
           export PRISMA_QUERY_ENGINE_LIBRARY="${prisma-engines}/lib/libquery_engine.node"
           export PRISMA_INTROSPECTION_ENGINE_BINARY="${prisma-engines}/bin/introspection-engine"
           export PRISMA_FMT_BINARY="${prisma-engines}/bin/prisma-fmt"
-          _SECRET=${localSecret}
-          cat > .env << EOF
-          NEXTAUTH_SECRET=$_SECRET
-          NEXTAUTH_URL=${lib.escapeShellArg authUrl}
-          DATABASE_URL=${lib.escapeShellArg databaseURI}
-          EOF
-          cp -r --no-preserve-mode ${placeholder "out"} $out
-
+        '';
+        preStart =
+          let
+            localSecret = if secret != null then secret else ''cat ${secretFile}'';
+          in
+          runCommand "${pname}-${version}-wrapped" { meta = placeholder "meta"; } ''
+            ${commonEnvironment}
+            export HOME=/var/lib/linkwarden
+            _SECRET=${localSecret}
+            cat > .env << EOF
+            NEXTAUTH_SECRET=$_SECRET
+            NEXTAUTH_URL=${authUrl}
+            DATABASE_URL=${databaseURI}
+            EOF
+            cp -r --no-preserve=mode ${linkwarden} $out
+            ln -s "${dataStoragePath}" $out/data
+            chmod a+x \
+              $out/node_modules/prisma/build/index.js \
+              $out/node_modules/.bin/playwright \
+              $out/node_modules/.bin/next
+            find $out/node_modules/.bin -type f -exec chmod a+x {} \;
+          '';
+      in
+      {
+        rootFolder = preStart.outPath;
+        preStartScript = writers.writeBash "${pname}-${version}-preStart" ''
+          cd ${preStart.outPath}
+          ${commonEnvironment}
           ${yarn}/bin/yarn --offline run prisma migrate deploy
         '';
-      start = writeShellScript "${pname}-${version}-start" ''
-        cd ${passthru.preStart}
-        ${yarn}/bin/yarn start
+        startScript = writers.writeBash "${pname}-${version}-start" ''
+          cd ${preStart.outPath}
+          ${yarn}/bin/yarn start
 
-      '';
+        '';
+      };
+    meta = {
+      description = "Self-hosted collaborative bookmark manager to collect, organize, and preserve webpages and articles";
+      downloadPage = "https://github.com/linkwarden/linkwarden/releases";
+      homepage = "https://linkwarden.app/";
+      license = lib.licenses.agpl3Only;
+      maintainers = [ lib.maintainers.ericthemagician ];
     };
-
-  meta = {
-    description = "Self-hosted collaborative bookmark manager to collect, organize, and preserve webpages and articles";
-    downloadPage = "https://github.com/linkwarden/linkwarden/releases";
-    homepage = "https://linkwarden.app/";
-    license = lib.licenses.agpl3Only;
-    maintainers = [ lib.maintainers.ericthemagician ];
   };
-}
+in
+linkwarden
diff --git a/pkgs/by-name/li/linkwarden/patches/0001.executable.diff b/pkgs/by-name/li/linkwarden/patches/0001.executable.diff
new file mode 100644
index 000000000000..ba450454c9ae
--- /dev/null
+++ b/pkgs/by-name/li/linkwarden/patches/0001.executable.diff
@@ -0,0 +1,13 @@
+--- a/lib/api/archiveHandler.ts	2024-09-15 12:48:19.171064883 -0700
++++ b/lib/api/archiveHandler.ts	2024-09-15 12:53:08.037788287 -0700
+@@ -44,6 +44,10 @@
+     };
+   }
+ 
++  if (process.env.NIXPKGS_PLAYRIGHT_EXECUTABLE_PATH){
++      browserOptions.executablePath = process.env.NIXPKGS_PLAYRIGHT_EXECUTABLE_PATH;
++  }
++
+   const browser = await chromium.launch(browserOptions);
+   const context = await browser.newContext({
+     ...devices["Desktop Chrome"],
