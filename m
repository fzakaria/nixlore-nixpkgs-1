From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bruno-cli: init at 1.34.2
Date: Thu, 07 Nov 2024 22:20:59 +0000
Message-ID: <354339.patch.3649bd752c8d@nixpkgs.nixlore.dev>
In-Reply-To: <354339@nixpkgs.nixlore.dev>
References: <354339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354339/commits/3649bd752c8d6a9a79e6732a3253328e23568176
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/br/bruno-cli/package.nix | 43 +++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/br/bruno-cli/package.nix

diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
new file mode 100644
index 000000000000..e1892d771520
--- /dev/null
+++ b/pkgs/by-name/br/bruno-cli/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildNpmPackage,
+  bruno,
+  pkg-config,
+}:
+
+buildNpmPackage {
+  pname = "bruno-cli";
+  inherit (bruno) version src npmDepsHash;
+
+  npmWorkspace = "packages/bruno-cli";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  dontNpmBuild = true;
+  postBuild = ''
+    npm run build --workspace=packages/bruno-common
+    npm run build --workspace=packages/bruno-query
+    npm run build --workspace=packages/bruno-graphql-docs
+
+    npm run sandbox:bundle-libraries --workspace=packages/bruno-js
+  '';
+
+  preFixup = ''
+    cp -r packages $out/lib/node_modules/usebruno
+
+    for item in typescript next @next @tabler pdfjs-dist @reduxjs @babel prettier @types; do
+     rm -rfv $(find $out -type d -name $item)
+    done
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/bru \
+      --prefix NODE_PATH : $out/lib/node_modules/usebruno/node_modules/electron-notarize/node_modules \
+      --prefix NODE_PATH : $out/lib/node_modules
+  '';
+
+  buildInputs = bruno.buildInputs ++ [ ];
+
+  ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+
+}
