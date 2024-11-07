From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bruno-cli: init at 1.34.2
Date: Thu, 07 Nov 2024 00:22:53 +0000
Message-ID: <354111.patch.358c74b3328b@nixpkgs.nixlore.dev>
In-Reply-To: <354111@nixpkgs.nixlore.dev>
References: <354111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354111/commits/358c74b3328b27639b3a97264effb74fa0f90e11
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno-cli/package.nix | 99 +++++++++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/br/bruno-cli/package.nix

diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
new file mode 100644
index 000000000000..51d771e9a3eb
--- /dev/null
+++ b/pkgs/by-name/br/bruno-cli/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  bruno,
+  pkg-config,
+  pango,
+  apple-sdk_11,
+  testers,
+  bruno-cli,
+}:
+
+let
+  pname = "bruno-cli";
+in
+buildNpmPackage {
+  inherit pname;
+
+  # since they only make releases and git tags for bruno,
+  # we lie about bruno-cli's version and say it's the same as bruno's
+  # to keep them in sync with easier maintenance
+  inherit (bruno) version src npmDepsHash;
+
+  npmWorkspace = "packages/bruno-cli";
+  npmFlags = [ "--legacy-peer-deps" ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      pango
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # fix for: https://github.com/NixOS/nixpkgs/issues/272156
+      apple-sdk_11
+    ];
+
+  ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+
+  buildPhase = ''
+    runHook preBuild
+
+    npm run build --workspace=packages/bruno-common
+    npm run build --workspace=packages/bruno-graphql-docs
+    npm run build --workspace=packages/bruno-query
+
+    npm run sandbox:bundle-libraries --workspace=packages/bruno-js
+
+    runHook postBuild
+  '';
+
+  npmPackFlags = [ "--ignore-scripts" ];
+
+  postInstall = ''
+    cp -r packages $out/lib/node_modules/usebruno
+
+    echo "Removing unnecessary files"
+    pushd $out/lib/node_modules/usebruno
+    rm -rfv packages/bruno-{app,electron,tests,toml,schema,docs}
+    rm -rfv packages/*/node_modules/typescript
+    rm -rfv node_modules/{next,@next,@tabler,pdfjs-dist,*redux*,*babel*,prettier,@types*,*react*,*graphiql*}
+    for pattern in '*.map' '*.map.js' '*.ts'; do
+      find . -type f -name "$pattern" -exec rm -v {} +
+    done
+    popd
+    echo "Removed unnecessary files"
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/bru \
+      --prefix NODE_PATH : $out/lib/node_modules/usebruno/packages/bruno-cli/node_modules \
+      --prefix NODE_PATH : $out/lib/node_modules
+  '';
+
+  passthru.tests.help = testers.runCommand {
+    name = "${pname}-help-test";
+    nativeBuildInputs = [ bruno-cli ];
+    script = ''
+      bru --help && touch $out
+    '';
+  };
+
+  meta = {
+    description = "CLI of the open-source IDE For exploring and testing APIs";
+    homepage = "https://www.usebruno.com";
+    license = lib.licenses.mit;
+    mainProgram = "bru";
+    maintainers = with lib.maintainers; [
+      gepbird
+      kashw2
+      lucasew
+      mattpolzin
+      water-sucks
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
