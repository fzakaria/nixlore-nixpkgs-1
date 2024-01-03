From: "Carlos Alexandro Becker" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] overseerr: init at 1.33.2
Date: Wed, 03 Jan 2024 17:34:01 +0000
Message-ID: <278526.patch.c3c87b0068f6@nixpkgs.nixlore.dev>
In-Reply-To: <278526@nixpkgs.nixlore.dev>
References: <278526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278526/commits/c3c87b0068f6117ff738062a5a7efc28d63af5d3
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Carlos Alexandro Becker <caarlos0@users.noreply.github.com>
---
 pkgs/by-name/ov/overseerr/package.nix | 78 +++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/ov/overseerr/package.nix

diff --git a/pkgs/by-name/ov/overseerr/package.nix b/pkgs/by-name/ov/overseerr/package.nix
new file mode 100644
index 000000000000..d56c78bee5d6
--- /dev/null
+++ b/pkgs/by-name/ov/overseerr/package.nix
@@ -0,0 +1,78 @@
+{ lib
+, mkYarnPackage
+, fetchFromGitHub
+, fetchYarnDeps
+, nodejs
+, python3
+, makeWrapper
+}:
+
+mkYarnPackage rec {
+  pname = "overseerr";
+  version = "1.33.2";
+
+  src = fetchFromGitHub {
+    owner = "sct";
+    repo = "overseerr";
+    rev = "v${version}";
+    hash = "sha256-xDzWyU4f56+0Tpk87LpH6zXtxmRxVMCKySCY6WD5go0=";
+  };
+
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${src}/yarn.lock";
+    hash = "sha256-SZwhC6djgU5qshtDhQnkz/INeklp/c+BKjn7ao0r5IE=";
+  };
+
+  env = {
+    CYPRESS_INSTALL_BINARY = 0; # cypress tries to download binaries otherwise
+  };
+
+  nativeBuildInputs = [ nodejs makeWrapper ];
+
+  # Fixes "SQLite package has not been found installed" at launch
+  pkgConfig.sqlite3 = {
+    nativeBuildInputs = [ nodejs.pkgs.node-pre-gyp python3 ];
+    postInstall = ''
+      export CPPFLAGS="-I${nodejs}/include/node"
+      node-pre-gyp install --prefer-offline --build-from-source --nodedir=${nodejs}/include/node
+      rm -r build-tmp-napi-v6
+    '';
+  };
+
+  # Fixes MODULE_NOT_FOUND at launch.
+  pkgConfig.bcrypt = {
+    nativeBuildInputs = [ nodejs.pkgs.node-pre-gyp python3 ];
+    postInstall = ''
+      export CPPFLAGS="-I${nodejs}/include/node"
+      node-pre-gyp install --prefer-offline --build-from-source --nodedir=${nodejs}/include/node
+    '';
+  };
+
+  postInstall = ''
+    makeWrapper '${nodejs}/bin/node' "$out/bin/overseerr" \
+      --add-flags "$out/libexec/overseerr/deps/overseerr/dist/index.js" \
+      --set NODE_ENV production
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    shopt -s dotglob
+    pushd deps/overseerr
+    rm -rf config/
+    yarn --offline build
+    rm -rf .next/cache
+    popd
+    runHook postBuild
+  '';
+
+  distPhase = "true";
+
+  meta = {
+    description = "Request management and media discovery tool for the Plex ecosystem";
+    homepage = "https://github.com/sct/overseerr";
+    license = lib.licenses.mit;
+    mainProgram = "overseerr";
+    maintainers = with lib.maintainers; [ caarlos0 ];
+  };
+}
