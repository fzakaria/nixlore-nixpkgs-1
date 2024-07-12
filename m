From: "Drewry Pope" <drewrypope@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] auto-patch and build workerd
Date: Fri, 12 Jul 2024 05:42:55 +0000
Message-ID: <326475.patch.597befae0978@nixpkgs.nixlore.dev>
In-Reply-To: <326475@nixpkgs.nixlore.dev>
References: <326475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326475/commits/597befae0978a835138c3516757560420daee700
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: @seanrmurphy
---
 pkgs/by-name/wr/wrangler/package.nix | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
index 816b19d55dc8..9e8ba3e5eb73 100644
--- a/pkgs/by-name/wr/wrangler/package.nix
+++ b/pkgs/by-name/wr/wrangler/package.nix
@@ -5,6 +5,8 @@
   fetchFromGitHub,
   pnpm_9,
   nodejs,
+  npmHooks,
+  writeScriptBin
 }:
 let
   srcHash = "sha256-/4iIkvSn85fkRggmIha2kRlW0MEwvzy0ZAmIb8+LpZQ=";
@@ -21,9 +23,17 @@ in
     hash = "${srcHash}";
   };
 
+  buildInputs = [
+    pkgs.llvmPackages.libcxx
+    pkgs.llvmPackages.libunwind
+    pkgs.musl
+    pkgs.xorg.libX11
+  ] ++ lib.optional stdenv.isLinux pkgs.autoPatchelfHook;
+
   nativeBuildInputs = [
     nodejs
     pnpm_9.configHook
+    pkgs.autoPatchelfHook
   ];
 
   pnpmDeps = pnpm_9.fetchDeps {
@@ -31,13 +41,18 @@ in
     hash = "${pnpmDepsHash}";
   };
 
+  preBuild = ''
+    addAutoPatchelfSearchPath lib/node_modules/.pnpm/@cloudflare+workerd-linux-64@1.20240620.1/node_modules/@cloudflare/workerd-linux-64/bin/
+    '';
+
   # @cloudflare/vitest-pool-workers wanted to run a server as part of the build process
   # so I simply removed it
   postBuild = ''
     rm -fr packages/vitest-pool-workers
-    NODE_ENV="production" pnpm run build
-    # pnpm --offline deploy --frozen-lockfile --ignore-script --filter=bash-language-server server-deploy
-  '';
+    NODE_ENV="production" pnpm --filter miniflare run build
+    NODE_ENV="production" pnpm --filter wrangler run build
+    # pnpm --offline deploy --frozen-lockfile  --ignore-script  --filter=bash-language-server server-deploy
+    '';
 
   # this was taken from a previous script which was generated somehow
   wranglerScript = pkgs.writeText "wrangler" ''
@@ -74,13 +89,15 @@ in
     cp -r packages/wrangler/bin $out/lib/packages/wrangler
     cp -r packages/wrangler/wrangler-dist $out/lib/packages/wrangler
     cp -r packages/wrangler/node_modules $out/lib/packages/wrangler
-    cp -r packages/miniflare $out/lib/packages/
+    cp -r packages/wrangler/templates $out/lib/packages/wrangler
+    cp -r packages/wrangler/templates $out/lib/packages/wrangler
+    cp -r packages/miniflare $out/lib/packages
+    cp -r packages/workers-tsconfig $out/lib/packages
     cp $wranglerScript $out/bin/wrangler
     chmod a+x $out/bin/wrangler
     substituteInPlace $out/bin/wrangler --replace-warn /bin/sh ${pkgs.bash}/bin/sh
     substituteInPlace $out/bin/wrangler --replace-warn WRANGLER_PATH $out
   '';
-
   passthru.updateScript = ./update.sh;
 
   meta = {
