From: "jf-uu" <181011550+jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] overseerr: init at 1.34.0
Date: Wed, 16 Apr 2025 17:31:35 +0000
Message-ID: <399266.patch.4b81ba62e708@nixpkgs.nixlore.dev>
In-Reply-To: <399266@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266/commits/4b81ba62e708592cfa7b9e017f2fe28ff498c27e
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overseerr/package.nix | 73 +++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/ov/overseerr/package.nix

diff --git a/pkgs/by-name/ov/overseerr/package.nix b/pkgs/by-name/ov/overseerr/package.nix
new file mode 100644
index 000000000000..b3933754c950
--- /dev/null
+++ b/pkgs/by-name/ov/overseerr/package.nix
@@ -0,0 +1,73 @@
+{
+  fetchFromGitHub,
+  fetchYarnDeps,
+  lib,
+  makeWrapper,
+  node-gyp,
+  node-pre-gyp,
+  nodejs,
+  python3,
+  stdenv,
+  yarnBuildHook,
+  yarnConfigHook,
+  yarnInstallHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "overseerr";
+  version = "1.34.0";
+
+  src = fetchFromGitHub {
+    owner = "sct";
+    repo = "overseerr";
+    tag = "v${version}";
+    hash = "sha256-4332XsupUGjkFo0+4wn2fUyK5/y6EQoPaAuayBH/myk=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${src}/yarn.lock";
+    hash = "sha256-f30P+/DxDz9uBmdgvaYK4YOAUmVce8MUnNHBXr8/yKc=";
+  };
+
+  env.CYPRESS_INSTALL_BINARY = 0;
+
+  nativeBuildInputs = [
+    makeWrapper
+    node-gyp
+    node-pre-gyp
+    nodejs
+    python3
+    yarnBuildHook
+    yarnConfigHook
+    yarnInstallHook
+  ];
+
+  postInstall = ''
+    # Fixes "Error: Cannot find module" (bcrypt) and "SQLite package has not been found installed".
+    pushd $out/lib/node_modules/overseerr/node_modules
+    for module in bcrypt sqlite3; do
+      pushd $module
+      node-pre-gyp rebuild --build-from-source --nodedir=${nodejs} --prefer-offline
+      popd
+    done
+
+    makeWrapper "${lib.getExe nodejs}" "$out/bin/overseerr" \
+      --set NODE_ENV production \
+      --chdir "$out/lib/node_modules/overseerr" \
+      --add-flags "dist/index.js" \
+      --add-flags "--"
+  '';
+
+  meta = {
+    badPlatforms = [
+      # FileNotFoundError: [Errno 2] No such file or directory: 'xcodebuild'
+      lib.systems.inspect.patterns.isDarwin
+    ];
+    changelog = "https://github.com/sct/overseerr/releases/tag/v${version}";
+    description = "Request management and media discovery tool for the Plex ecosystem";
+    homepage = "https://github.com/sct/overseerr";
+    license = lib.licenses.mit;
+    mainProgram = "overseerr";
+    maintainers = with lib.maintainers; [ jf-uu ];
+  };
+}
