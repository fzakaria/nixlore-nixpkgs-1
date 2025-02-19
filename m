From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostfolio: init at 2.139.1
Date: Wed, 19 Feb 2025 14:14:08 +0000
Message-ID: <383390.patch.d5051fcc52ba@nixpkgs.nixlore.dev>
In-Reply-To: <383390@nixpkgs.nixlore.dev>
References: <383390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383390/commits/d5051fcc52bab18ddfdee668651cf040adc45bed
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostfolio/package.nix | 89 ++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghostfolio/package.nix

diff --git a/pkgs/by-name/gh/ghostfolio/package.nix b/pkgs/by-name/gh/ghostfolio/package.nix
new file mode 100644
index 000000000000..d473c5e4e38e
--- /dev/null
+++ b/pkgs/by-name/gh/ghostfolio/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs,
+  faketty,
+  openssl,
+  prisma,
+  prisma-engines,
+}:
+
+buildNpmPackage rec {
+  pname = "ghostfolio";
+  version = "2.139.1";
+
+  src = fetchFromGitHub {
+    owner = "ghostfolio";
+    repo = "ghostfolio";
+    tag = version;
+    hash = "sha256-0NOcmqgHHTUKOZ+l4FBzWO9qxK3vlxrr5dVpbMUNVDo=";
+    # populate values that require us to use git. By doing this in postFetch we
+    # can delete .git afterwards and maintain better reproducibility of the src.
+    leaveDotGit = true;
+    postFetch = ''
+      date -u -d "@$(git -C $out log -1 --pretty=%ct)" +%s%3N > $out/SOURCE_DATE_EPOCH
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+
+  npmDepsHash = "sha256-/2bGyWf/FBQzgwU5PFLDHtzaDVKqyfkS9naOsL6RQSU=";
+
+  nativeBuildInputs = [
+    prisma
+    faketty
+  ];
+
+  # Disallow cypress from downloading binaries in sandbox
+  env.CYPRESS_INSTALL_BINARY = "0";
+
+  buildPhase = ''
+    runHook preBuild
+
+    prisma generate
+
+    substituteInPlace replace.build.mjs \
+      --replace-fail 'new Date()' "new Date(''$(<SOURCE_DATE_EPOCH))"
+
+    # Workaround for https://github.com/nrwl/nx/issues/22445
+    faketty npm run build:production
+
+    cp -r node_modules dist/apps/api/
+    cp -r prisma dist/apps/api/
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/node_modules/ghostfolio"
+    cp -r dist/apps/{api,client} "$out/lib/node_modules/ghostfolio/"
+
+    mkdir "$out/bin"
+    makeWrapper ${lib.getExe nodejs} "$out/bin/ghostfolio" \
+      --add-flags "$out/lib/node_modules/ghostfolio/api/main" "''${user_args[@]}" \
+      --prefix PATH : ${lib.makeBinPath [ openssl ]} \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ openssl ]} \
+      ${lib.concatStringsSep " " (
+        lib.mapAttrsToList (name: value: "--set ${name} ${lib.escapeShellArg value}") {
+          PRISMA_SCHEMA_ENGINE_BINARY = lib.getExe' prisma-engines "schema-engine";
+          PRISMA_QUERY_ENGINE_BINARY = lib.getExe' prisma-engines "query-engine";
+          PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines}/lib/libquery_engine.node";
+          PRISMA_INTROSPECTION_ENGINE_BINARY = lib.getExe' prisma-engines "introspection-engine";
+          PRISMA_FMT_BINARY = lib.getExe' prisma-engines "prisma-fmt";
+        }
+      )}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open Source Wealth Management Software";
+    homepage = "https://github.com/ghostfolio/ghostfolio";
+    changelog = "https://github.com/ghostfolio/ghostfolio/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    mainProgram = "ghostfolio";
+  };
+}
