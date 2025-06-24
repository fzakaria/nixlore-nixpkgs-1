From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: 1.2.0 -> 1.8.0
Date: Tue, 24 Jun 2025 11:28:17 +0000
Message-ID: <419533.patch.0e85afdad01e@nixpkgs.nixlore.dev>
In-Reply-To: <419533@nixpkgs.nixlore.dev>
References: <419533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419533/commits/0e85afdad01e3d4e3d30519dfec79027425c573c
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- This update introduces the PostgreSQL database type, which can be
  selected instead of SQLite.
- The derivation is now using `finalAttrs`, as buildNpmPackage supports
  it, so there's no reason to use `rec`.
- Finally, in order to simplify the module and allow non-NixOS users to
  use the Pangolin server, the minified `.mjs` files have been wrapped
  into shell scripts that can set up an appropriate environment for the
  server.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 152 +++++++++++++++++----
 1 file changed, 127 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index e9fa117d694c..5b0770516cd8 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -3,28 +3,58 @@
   fetchFromGitHub,
   esbuild,
   buildNpmPackage,
+  makeWrapper,
+  formats,
   inter,
+  databaseType ? "sqlite",
+  environmentVariables ? { },
 }:
 
-buildNpmPackage rec {
+assert lib.assertOneOf "databaseType" databaseType [
+  "sqlite"
+  "pg"
+];
+
+let
+  db =
+    isLong:
+    if (databaseType == "sqlite") then
+      "sqlite"
+    else if isLong then
+      "postgresql"
+    else
+      "pg";
+in
+
+buildNpmPackage (finalAttrs: {
   pname = "pangolin";
-  version = "1.2.0";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "pangolin";
-    tag = version;
-    hash = "sha256-2yrim4pr8cgIh/FBuGIuK+ycwImpMiz+m21H5qYARmU=";
+    tag = finalAttrs.version;
+    hash = "sha256-Cy5COyZAH0NPQDMpKUmweYWkyupDC2sNf2CP+EJ5GiE=";
   };
 
-  npmDepsHash = "sha256-fi4e79Bk1LC/LizBJ+EhCjDzLR5ZocgVyWbSXsEJKdw=";
-  nativeBuildInputs = [ esbuild ];
-  # Replace the googleapis.com Inter font with a local copy from nixpkgs
-  # based on
-  # https://github.com/NixOS/nixpkgs/blob/f7bf574774e466b984063a44330384cdbca67d6c/pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix
+  npmDepsHash = "sha256-OGqYmOO6pizcOrdaoSGgjDQgqpjU0SIw3ceh57eyjr4=";
+
+  nativeBuildInputs = [
+    esbuild
+    makeWrapper
+  ];
+
+  prePatch = ''
+    cat > server/db/index.ts << EOF
+    export * from "./${db false}";
+    EOF
+  '';
+
+  # Replace the googleapis.com Inter font with a local copy from Nixpkgs.
+  # Based on pkgs.nextjs-ollama-llm-ui.
   postPatch = ''
     substituteInPlace src/app/layout.tsx --replace-fail \
-      "{ Figtree, Inter } from \"next/font/google\"" \
+      "{ Inter } from \"next/font/google\"" \
       "localFont from \"next/font/local\""
 
     substituteInPlace src/app/layout.tsx --replace-fail \
@@ -34,33 +64,105 @@ buildNpmPackage rec {
     cp "${inter}/share/fonts/truetype/InterVariable.ttf" src/app/Inter.ttf
   '';
 
-  preBuild = ''
-    npx drizzle-kit generate --dialect sqlite --schema ./server/db/schemas/ --out init
-  '';
+  preBuild = "npx drizzle-kit generate --dialect ${db true} --schema ./server/db/${db false}/schema.ts --name migration --out init";
+
+  npmBuildScript = "build:${db false}";
+
+  postBuild = "npm run build:cli";
+
+  preInstall = "mkdir -p $out/{bin,share/pangolin}";
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/
 
-    cp -r .next/standalone/* $out/
-    cp -r .next/standalone/.next $out/
+    cp -r node_modules $out/share/pangolin
+
+    cp -r .next/standalone/.next $out/share/pangolin
+    cp .next/standalone/package.json $out/share/pangolin
+
+    cp -r .next/static $out/share/pangolin/.next/static
+    cp -r public $out/share/pangolin/public
 
-    cp -r .next/static $out/.next/static
-    cp -r dist $out/dist
-    cp -r init $out/dist/init
+    cp -r dist $out/share/pangolin/dist
+    cp -r init $out/share/pangolin/dist/init
+
+    cp server/db/names.json $out/share/pangolin/dist/names.json
 
-    cp server/db/names.json $out/dist/names.json
-    cp -r public $out/public
-    cp -r node_modules $out/
     runHook postInstall
   '';
 
+  preFixup =
+    let
+      defaultConfig = (formats.yaml { }).generate "pangolin-default-config" {
+        app.dashboard_url = "https://pangolin.example.test";
+        domains.domain1.base_domain = "example.test";
+        gerbil.base_endpoint = "pangolin.example.test";
+        server.secret = "A secret string used for encrypting sensitive data. Must be at least 8 characters long.";
+      };
+      variablesMapped =
+        isServer:
+        (lib.concatMapAttrsStringSep " " (name: value: "--set ${name} ${value}") (
+          {
+            NODE_OPTIONS = "enable-source-maps";
+            NODE_ENV = "development";
+            ENVIRONMENT = "prod";
+          }
+          // environmentVariables
+        ))
+        # If we're running Pangolin, test if we have a .nix_skip_setup file in the public
+        # and .next directories. If we don't, clean them up and re-create them.
+        + lib.optionalString isServer " --run '${
+           (lib.concatMapStringsSep " && "
+             (
+               dir:
+               "test -f ${dir}/.nix_skip_setup || { rm -${lib.optionalString (dir == ".next") "r"}f ${dir} && ${
+                 if (dir == ".next") then "cp -rd" else "ln -s"
+               } ${placeholder "out"}/share/pangolin/${dir} .; }"
+             )
+             [
+               ".next"
+               "public"
+               "node_modules"
+             ]
+           )
+           # Also deploy a small config (if none exists) and run the
+           # database migrations before running the server.
+         } && test -f config/config.yml || { install -Dm600 ${defaultConfig} config/config.yml && { test -z $EDITOR && { echo \"Please edit $(pwd)/config/config.yml\" and run the server again. && exit 255; } || $EDITOR config/config.yml; }; } && command ${placeholder "out"}/bin/migrate-pangolin-database'";
+    in
+    lib.concatMapStrings
+      (
+        attr:
+        "makeWrapper $out/share/pangolin/dist/${attr.mjs}.mjs $out/bin/${attr.command} ${
+          variablesMapped (attr.mjs == "server")
+        }\n"
+      )
+      [
+        {
+          mjs = "cli";
+          command = "pangctl";
+        }
+        {
+          mjs = "migrations";
+          command = "migrate-pangolin-database";
+        }
+        {
+          mjs = "server";
+          command = "pangolin";
+        }
+      ];
+
+  passthru = { inherit databaseType; };
+
   meta = {
     description = "Tunneled reverse proxy server with identity and access control";
     homepage = "https://github.com/fosrl/pangolin";
-    changelog = "https://github.com/fosrl/pangolin/releases/tag/${version}";
+    changelog = "https://github.com/fosrl/pangolin/releases/tag/${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ jackr ];
+    maintainers = with lib.maintainers; [
+      jackr
+      sigmasquadron
+    ];
     platforms = lib.platforms.linux;
+    mainProgram = "pangolin";
   };
-}
+})
