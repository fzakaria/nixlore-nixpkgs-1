From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pomerium: move to by-name
Date: Tue, 01 Oct 2024 02:21:07 +0000
Message-ID: <345627.patch.2a42c191d437@nixpkgs.nixlore.dev>
In-Reply-To: <345627@nixpkgs.nixlore.dev>
References: <345627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345627/commits/2a42c191d437b0a78dd0cee334ccb32d3703af61
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...low-specification-of-external-binary.patch |  63 +++++++++
 pkgs/by-name/po/pomerium/package.json         |  61 ++++++++
 pkgs/by-name/po/pomerium/package.nix          | 130 ++++++++++++++++++
 pkgs/by-name/po/pomerium/updater.sh           |  23 ++++
 pkgs/by-name/po/pomerium/yarn-hash            |   1 +
 ...low-specification-of-external-binary.patch |  63 ---------
 pkgs/servers/http/pomerium/default.nix        | 130 ------------------
 pkgs/servers/http/pomerium/package.json       |  61 --------
 pkgs/servers/http/pomerium/updater.sh         |  23 ----
 pkgs/servers/http/pomerium/yarn-hash          |   1 -
 pkgs/top-level/all-packages.nix               |   1 -
 11 files changed, 278 insertions(+), 279 deletions(-)
 create mode 100644 pkgs/by-name/po/pomerium/0001-envoy-allow-specification-of-external-binary.patch
 create mode 100644 pkgs/by-name/po/pomerium/package.json
 create mode 100644 pkgs/by-name/po/pomerium/package.nix
 create mode 100755 pkgs/by-name/po/pomerium/updater.sh
 create mode 100644 pkgs/by-name/po/pomerium/yarn-hash
 delete mode 100644 pkgs/servers/http/pomerium/0001-envoy-allow-specification-of-external-binary.patch
 delete mode 100644 pkgs/servers/http/pomerium/default.nix
 delete mode 100644 pkgs/servers/http/pomerium/package.json
 delete mode 100755 pkgs/servers/http/pomerium/updater.sh
 delete mode 100644 pkgs/servers/http/pomerium/yarn-hash

diff --git a/pkgs/by-name/po/pomerium/0001-envoy-allow-specification-of-external-binary.patch b/pkgs/by-name/po/pomerium/0001-envoy-allow-specification-of-external-binary.patch
new file mode 100644
index 000000000000..d595dc6ccae2
--- /dev/null
+++ b/pkgs/by-name/po/pomerium/0001-envoy-allow-specification-of-external-binary.patch
@@ -0,0 +1,63 @@
+From fa51c56049a99ef17d86b0327bcf66f47338da45 Mon Sep 17 00:00:00 2001
+From: Morgan Helton <mhelton@gmail.com>
+Date: Sun, 26 May 2024 12:17:01 -0500
+Subject: [PATCH] envoy: allow specification of external binary
+
+---
+ pkg/envoy/envoy.go | 17 ++++++++++-------
+ 1 file changed, 10 insertions(+), 7 deletions(-)
+
+diff --git a/pkg/envoy/envoy.go b/pkg/envoy/envoy.go
+index 62f2d34c..879001cd 100644
+--- a/pkg/envoy/envoy.go
++++ b/pkg/envoy/envoy.go
+@@ -8,9 +8,9 @@ import (
+ 	"errors"
+ 	"fmt"
+ 	"io"
++	"io/fs"
+ 	"os"
+ 	"os/exec"
+-	"path"
+ 	"path/filepath"
+ 	"regexp"
+ 	"strconv"
+@@ -34,8 +34,12 @@ import (
+ 
+ const (
+ 	configFileName = "envoy-config.yaml"
++	workingDirectoryName = ".pomerium-envoy"
++	embeddedEnvoyPermissions     fs.FileMode = 0o700
+ )
+ 
++var OverrideEnvoyPath = ""
++
+ type serverOptions struct {
+ 	services string
+ 	logLevel config.LogLevel
+@@ -58,17 +62,16 @@ type Server struct {
+ 
+ // NewServer creates a new server with traffic routed by envoy.
+ func NewServer(ctx context.Context, src config.Source, builder *envoyconfig.Builder) (*Server, error) {
+-	if err := preserveRlimitNofile(); err != nil {
+-		log.Debug(ctx).Err(err).Msg("couldn't preserve RLIMIT_NOFILE before starting Envoy")
+-	}
++	envoyPath := OverrideEnvoyPath
++	wd := filepath.Join(os.TempDir(), workingDirectoryName)
+ 
+-	envoyPath, err := Extract()
++	err := os.MkdirAll(wd, embeddedEnvoyPermissions)
+ 	if err != nil {
+-		return nil, fmt.Errorf("extracting envoy: %w", err)
++		return nil, fmt.Errorf("error creating temporary working directory for envoy: %w", err)
+ 	}
+ 
+ 	srv := &Server{
+-		wd:        path.Dir(envoyPath),
++		wd:        wd,
+ 		builder:   builder,
+ 		grpcPort:  src.GetConfig().GRPCPort,
+ 		httpPort:  src.GetConfig().HTTPPort,
+-- 
+2.44.1
+
diff --git a/pkgs/by-name/po/pomerium/package.json b/pkgs/by-name/po/pomerium/package.json
new file mode 100644
index 000000000000..59e65c4fcbaa
--- /dev/null
+++ b/pkgs/by-name/po/pomerium/package.json
@@ -0,0 +1,61 @@
+{
+  "name": "pomerium",
+  "version": "1.0.0",
+  "main": "src/index.tsx",
+  "license": "Apache-2.0",
+  "scripts": {
+    "build": "ts-node ./scripts/esbuild.ts",
+    "format": "prettier --write .",
+    "lint": "eslint .",
+    "watch": "ts-node ./scripts/esbuild.ts --watch"
+  },
+  "browserslist": {
+    "production": [
+      ">0.2%",
+      "not dead",
+      "not op_mini all"
+    ],
+    "development": [
+      "last 1 chrome version",
+      "last 1 firefox version",
+      "last 1 safari version"
+    ]
+  },
+  "dependencies": {
+    "@babel/core": "^7.0.0",
+    "@emotion/react": "^11.7.1",
+    "@emotion/styled": "^11.11.0",
+    "@fontsource/dm-mono": "^5.0.14",
+    "@fontsource/dm-sans": "^5.0.13",
+    "@mui/icons-material": "^5.14.9",
+    "@mui/material": "^5.4.0",
+    "lodash": "^4.17.21",
+    "markdown-to-jsx": "^7.2.1",
+    "react": "^17.0.2",
+    "react-dom": "^17.0.2",
+    "react-feather": "^2.0.10"
+  },
+  "devDependencies": {
+    "@trivago/prettier-plugin-sort-imports": "^4.2.1",
+    "@types/lodash": "^4.17.1",
+    "@types/node": "^20.12.11",
+    "@types/react": "^17.0.34",
+    "@types/react-dom": "^17.0.11",
+    "@typescript-eslint/eslint-plugin": "^5.10.2",
+    "@typescript-eslint/parser": "^5.59.11",
+    "esbuild": "^0.21.1",
+    "eslint": "7.32.0",
+    "eslint-config-prettier": "^8.3.0",
+    "eslint-plugin-react": "^7.28.0",
+    "prettier": "^2.4.1",
+    "ts-node": "^10.9.1",
+    "typescript": "^5.1.3"
+  },
+  "prettier": {
+    "importOrder": [
+      "^[./]"
+    ],
+    "importOrderSeparation": true,
+    "importOrderSortSpecifiers": true
+  }
+}
diff --git a/pkgs/by-name/po/pomerium/package.nix b/pkgs/by-name/po/pomerium/package.nix
new file mode 100644
index 000000000000..8e78b8f07287
--- /dev/null
+++ b/pkgs/by-name/po/pomerium/package.nix
@@ -0,0 +1,130 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+, envoy
+, mkYarnPackage
+, fetchYarnDeps
+, nixosTests
+, pomerium-cli
+}:
+
+let
+  inherit (lib) concatStringsSep concatMap id mapAttrsToList;
+in
+buildGoModule rec {
+  pname = "pomerium";
+  version = "0.26.1";
+  src = fetchFromGitHub {
+    owner = "pomerium";
+    repo = "pomerium";
+    rev = "v${version}";
+    hash = "sha256-lMI6dVCTInqHsz4N0HsOVUQo8TkheAwr54FW46r+DUA=";
+  };
+
+  vendorHash = "sha256-AHlnhAh4RBz8aJoFJjbX/MUDHq81xK7b7gvCyuV3gjU=";
+
+  ui = mkYarnPackage {
+    inherit version;
+    src = "${src}/ui";
+
+    packageJSON = ./package.json;
+    offlineCache = fetchYarnDeps {
+      yarnLock = "${src}/ui/yarn.lock";
+      sha256 = lib.fileContents ./yarn-hash;
+    };
+
+    buildPhase = ''
+      runHook preBuild
+      yarn --offline build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp -R deps/pomerium/dist $out
+      runHook postInstall
+    '';
+
+    doDist = false;
+  };
+
+  subPackages = [
+    "cmd/pomerium"
+  ];
+
+  # patch pomerium to allow use of external envoy
+  patches = [
+    ./0001-envoy-allow-specification-of-external-binary.patch
+  ];
+
+  ldflags = let
+    # Set a variety of useful meta variables for stamping the build with.
+    setVars = {
+      "github.com/pomerium/pomerium/internal/version" = {
+        Version = "v${version}";
+        BuildMeta = "nixpkgs";
+        ProjectName = "pomerium";
+        ProjectURL = "github.com/pomerium/pomerium";
+      };
+      "github.com/pomerium/pomerium/pkg/envoy" = {
+        OverrideEnvoyPath = "${envoy}/bin/envoy";
+      };
+    };
+    concatStringsSpace = list: concatStringsSep " " list;
+    mapAttrsToFlatList = fn: list: concatMap id (mapAttrsToList fn list);
+    varFlags = concatStringsSpace (
+      mapAttrsToFlatList (package: packageVars:
+        mapAttrsToList (variable: value:
+          "-X ${package}.${variable}=${value}"
+        ) packageVars
+      ) setVars);
+  in [
+    "${varFlags}"
+  ];
+
+  preBuild = ''
+    # Replace embedded envoy with nothing.
+    # We set OverrideEnvoyPath above, so rawBinary should never get looked at
+    # but we still need to set a checksum/version.
+    rm pkg/envoy/files/files_{darwin,linux}*.go
+    cat <<EOF >pkg/envoy/files/files_external.go
+    package files
+
+    import _ "embed" // embed
+
+    var rawBinary []byte
+
+    //go:embed envoy.sha256
+    var rawChecksum string
+
+    //go:embed envoy.version
+    var rawVersion string
+    EOF
+    sha256sum '${envoy}/bin/envoy' > pkg/envoy/files/envoy.sha256
+    echo '${envoy.version}' > pkg/envoy/files/envoy.version
+
+    # put the built UI files where they will be picked up as part of binary build
+    cp -r ${ui}/* ui/dist
+  '';
+
+  installPhase = ''
+    install -Dm0755 $GOPATH/bin/pomerium $out/bin/pomerium
+  '';
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) pomerium;
+      inherit pomerium-cli;
+    };
+    updateScript = ./updater.sh;
+  };
+
+  meta = with lib; {
+    homepage = "https://pomerium.io";
+    description = "Authenticating reverse proxy";
+    mainProgram = "pomerium";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lukegb devusb ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/po/pomerium/updater.sh b/pkgs/by-name/po/pomerium/updater.sh
new file mode 100755
index 000000000000..0df47268ca96
--- /dev/null
+++ b/pkgs/by-name/po/pomerium/updater.sh
@@ -0,0 +1,23 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash -p gnugrep coreutils curl wget jq nix-update prefetch-yarn-deps
+
+set -euo pipefail
+pushd "$(dirname "${BASH_SOURCE[0]}")"
+
+owner="pomerium"
+repo="pomerium"
+version=`curl -s "https://api.github.com/repos/$owner/$repo/tags" | jq -r .[0].name | grep -oP "^v\K.*"`
+url="https://raw.githubusercontent.com/$owner/$repo/v$version/"
+
+if [[ "$UPDATE_NIX_OLD_VERSION" == "$version" ]]; then
+    echo "Already up to date!"
+    exit 0
+fi
+
+rm -f package.json yarn.lock
+wget "$url/ui/yarn.lock" "$url/ui/package.json"
+echo $(prefetch-yarn-deps) > yarn-hash
+rm -f yarn.lock
+
+popd
+nix-update pomerium --version $version
diff --git a/pkgs/by-name/po/pomerium/yarn-hash b/pkgs/by-name/po/pomerium/yarn-hash
new file mode 100644
index 000000000000..a631334cc391
--- /dev/null
+++ b/pkgs/by-name/po/pomerium/yarn-hash
@@ -0,0 +1 @@
+1xkn1zbhg4q35azlhcgc1bk1sykrawngq1fcb5r5ghgh3m2kmz76
diff --git a/pkgs/servers/http/pomerium/0001-envoy-allow-specification-of-external-binary.patch b/pkgs/servers/http/pomerium/0001-envoy-allow-specification-of-external-binary.patch
deleted file mode 100644
index d595dc6ccae2..000000000000
--- a/pkgs/servers/http/pomerium/0001-envoy-allow-specification-of-external-binary.patch
+++ /dev/null
@@ -1,63 +0,0 @@
-From fa51c56049a99ef17d86b0327bcf66f47338da45 Mon Sep 17 00:00:00 2001
-From: Morgan Helton <mhelton@gmail.com>
-Date: Sun, 26 May 2024 12:17:01 -0500
-Subject: [PATCH] envoy: allow specification of external binary
-
----
- pkg/envoy/envoy.go | 17 ++++++++++-------
- 1 file changed, 10 insertions(+), 7 deletions(-)
-
-diff --git a/pkg/envoy/envoy.go b/pkg/envoy/envoy.go
-index 62f2d34c..879001cd 100644
---- a/pkg/envoy/envoy.go
-+++ b/pkg/envoy/envoy.go
-@@ -8,9 +8,9 @@ import (
- 	"errors"
- 	"fmt"
- 	"io"
-+	"io/fs"
- 	"os"
- 	"os/exec"
--	"path"
- 	"path/filepath"
- 	"regexp"
- 	"strconv"
-@@ -34,8 +34,12 @@ import (
- 
- const (
- 	configFileName = "envoy-config.yaml"
-+	workingDirectoryName = ".pomerium-envoy"
-+	embeddedEnvoyPermissions     fs.FileMode = 0o700
- )
- 
-+var OverrideEnvoyPath = ""
-+
- type serverOptions struct {
- 	services string
- 	logLevel config.LogLevel
-@@ -58,17 +62,16 @@ type Server struct {
- 
- // NewServer creates a new server with traffic routed by envoy.
- func NewServer(ctx context.Context, src config.Source, builder *envoyconfig.Builder) (*Server, error) {
--	if err := preserveRlimitNofile(); err != nil {
--		log.Debug(ctx).Err(err).Msg("couldn't preserve RLIMIT_NOFILE before starting Envoy")
--	}
-+	envoyPath := OverrideEnvoyPath
-+	wd := filepath.Join(os.TempDir(), workingDirectoryName)
- 
--	envoyPath, err := Extract()
-+	err := os.MkdirAll(wd, embeddedEnvoyPermissions)
- 	if err != nil {
--		return nil, fmt.Errorf("extracting envoy: %w", err)
-+		return nil, fmt.Errorf("error creating temporary working directory for envoy: %w", err)
- 	}
- 
- 	srv := &Server{
--		wd:        path.Dir(envoyPath),
-+		wd:        wd,
- 		builder:   builder,
- 		grpcPort:  src.GetConfig().GRPCPort,
- 		httpPort:  src.GetConfig().HTTPPort,
--- 
-2.44.1
-
diff --git a/pkgs/servers/http/pomerium/default.nix b/pkgs/servers/http/pomerium/default.nix
deleted file mode 100644
index 8e78b8f07287..000000000000
--- a/pkgs/servers/http/pomerium/default.nix
+++ /dev/null
@@ -1,130 +0,0 @@
-{ buildGoModule
-, fetchFromGitHub
-, lib
-, envoy
-, mkYarnPackage
-, fetchYarnDeps
-, nixosTests
-, pomerium-cli
-}:
-
-let
-  inherit (lib) concatStringsSep concatMap id mapAttrsToList;
-in
-buildGoModule rec {
-  pname = "pomerium";
-  version = "0.26.1";
-  src = fetchFromGitHub {
-    owner = "pomerium";
-    repo = "pomerium";
-    rev = "v${version}";
-    hash = "sha256-lMI6dVCTInqHsz4N0HsOVUQo8TkheAwr54FW46r+DUA=";
-  };
-
-  vendorHash = "sha256-AHlnhAh4RBz8aJoFJjbX/MUDHq81xK7b7gvCyuV3gjU=";
-
-  ui = mkYarnPackage {
-    inherit version;
-    src = "${src}/ui";
-
-    packageJSON = ./package.json;
-    offlineCache = fetchYarnDeps {
-      yarnLock = "${src}/ui/yarn.lock";
-      sha256 = lib.fileContents ./yarn-hash;
-    };
-
-    buildPhase = ''
-      runHook preBuild
-      yarn --offline build
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      cp -R deps/pomerium/dist $out
-      runHook postInstall
-    '';
-
-    doDist = false;
-  };
-
-  subPackages = [
-    "cmd/pomerium"
-  ];
-
-  # patch pomerium to allow use of external envoy
-  patches = [
-    ./0001-envoy-allow-specification-of-external-binary.patch
-  ];
-
-  ldflags = let
-    # Set a variety of useful meta variables for stamping the build with.
-    setVars = {
-      "github.com/pomerium/pomerium/internal/version" = {
-        Version = "v${version}";
-        BuildMeta = "nixpkgs";
-        ProjectName = "pomerium";
-        ProjectURL = "github.com/pomerium/pomerium";
-      };
-      "github.com/pomerium/pomerium/pkg/envoy" = {
-        OverrideEnvoyPath = "${envoy}/bin/envoy";
-      };
-    };
-    concatStringsSpace = list: concatStringsSep " " list;
-    mapAttrsToFlatList = fn: list: concatMap id (mapAttrsToList fn list);
-    varFlags = concatStringsSpace (
-      mapAttrsToFlatList (package: packageVars:
-        mapAttrsToList (variable: value:
-          "-X ${package}.${variable}=${value}"
-        ) packageVars
-      ) setVars);
-  in [
-    "${varFlags}"
-  ];
-
-  preBuild = ''
-    # Replace embedded envoy with nothing.
-    # We set OverrideEnvoyPath above, so rawBinary should never get looked at
-    # but we still need to set a checksum/version.
-    rm pkg/envoy/files/files_{darwin,linux}*.go
-    cat <<EOF >pkg/envoy/files/files_external.go
-    package files
-
-    import _ "embed" // embed
-
-    var rawBinary []byte
-
-    //go:embed envoy.sha256
-    var rawChecksum string
-
-    //go:embed envoy.version
-    var rawVersion string
-    EOF
-    sha256sum '${envoy}/bin/envoy' > pkg/envoy/files/envoy.sha256
-    echo '${envoy.version}' > pkg/envoy/files/envoy.version
-
-    # put the built UI files where they will be picked up as part of binary build
-    cp -r ${ui}/* ui/dist
-  '';
-
-  installPhase = ''
-    install -Dm0755 $GOPATH/bin/pomerium $out/bin/pomerium
-  '';
-
-  passthru = {
-    tests = {
-      inherit (nixosTests) pomerium;
-      inherit pomerium-cli;
-    };
-    updateScript = ./updater.sh;
-  };
-
-  meta = with lib; {
-    homepage = "https://pomerium.io";
-    description = "Authenticating reverse proxy";
-    mainProgram = "pomerium";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ lukegb devusb ];
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
-  };
-}
diff --git a/pkgs/servers/http/pomerium/package.json b/pkgs/servers/http/pomerium/package.json
deleted file mode 100644
index 59e65c4fcbaa..000000000000
--- a/pkgs/servers/http/pomerium/package.json
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  "name": "pomerium",
-  "version": "1.0.0",
-  "main": "src/index.tsx",
-  "license": "Apache-2.0",
-  "scripts": {
-    "build": "ts-node ./scripts/esbuild.ts",
-    "format": "prettier --write .",
-    "lint": "eslint .",
-    "watch": "ts-node ./scripts/esbuild.ts --watch"
-  },
-  "browserslist": {
-    "production": [
-      ">0.2%",
-      "not dead",
-      "not op_mini all"
-    ],
-    "development": [
-      "last 1 chrome version",
-      "last 1 firefox version",
-      "last 1 safari version"
-    ]
-  },
-  "dependencies": {
-    "@babel/core": "^7.0.0",
-    "@emotion/react": "^11.7.1",
-    "@emotion/styled": "^11.11.0",
-    "@fontsource/dm-mono": "^5.0.14",
-    "@fontsource/dm-sans": "^5.0.13",
-    "@mui/icons-material": "^5.14.9",
-    "@mui/material": "^5.4.0",
-    "lodash": "^4.17.21",
-    "markdown-to-jsx": "^7.2.1",
-    "react": "^17.0.2",
-    "react-dom": "^17.0.2",
-    "react-feather": "^2.0.10"
-  },
-  "devDependencies": {
-    "@trivago/prettier-plugin-sort-imports": "^4.2.1",
-    "@types/lodash": "^4.17.1",
-    "@types/node": "^20.12.11",
-    "@types/react": "^17.0.34",
-    "@types/react-dom": "^17.0.11",
-    "@typescript-eslint/eslint-plugin": "^5.10.2",
-    "@typescript-eslint/parser": "^5.59.11",
-    "esbuild": "^0.21.1",
-    "eslint": "7.32.0",
-    "eslint-config-prettier": "^8.3.0",
-    "eslint-plugin-react": "^7.28.0",
-    "prettier": "^2.4.1",
-    "ts-node": "^10.9.1",
-    "typescript": "^5.1.3"
-  },
-  "prettier": {
-    "importOrder": [
-      "^[./]"
-    ],
-    "importOrderSeparation": true,
-    "importOrderSortSpecifiers": true
-  }
-}
diff --git a/pkgs/servers/http/pomerium/updater.sh b/pkgs/servers/http/pomerium/updater.sh
deleted file mode 100755
index 0df47268ca96..000000000000
--- a/pkgs/servers/http/pomerium/updater.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash -p gnugrep coreutils curl wget jq nix-update prefetch-yarn-deps
-
-set -euo pipefail
-pushd "$(dirname "${BASH_SOURCE[0]}")"
-
-owner="pomerium"
-repo="pomerium"
-version=`curl -s "https://api.github.com/repos/$owner/$repo/tags" | jq -r .[0].name | grep -oP "^v\K.*"`
-url="https://raw.githubusercontent.com/$owner/$repo/v$version/"
-
-if [[ "$UPDATE_NIX_OLD_VERSION" == "$version" ]]; then
-    echo "Already up to date!"
-    exit 0
-fi
-
-rm -f package.json yarn.lock
-wget "$url/ui/yarn.lock" "$url/ui/package.json"
-echo $(prefetch-yarn-deps) > yarn-hash
-rm -f yarn.lock
-
-popd
-nix-update pomerium --version $version
diff --git a/pkgs/servers/http/pomerium/yarn-hash b/pkgs/servers/http/pomerium/yarn-hash
deleted file mode 100644
index a631334cc391..000000000000
--- a/pkgs/servers/http/pomerium/yarn-hash
+++ /dev/null
@@ -1 +0,0 @@
-1xkn1zbhg4q35azlhcgc1bk1sykrawngq1fcb5r5ghgh3m2kmz76
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 131cca72e54e..271c5ee0343d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24898,7 +24898,6 @@ with pkgs;
 
   pflogsumm = callPackage ../servers/mail/postfix/pflogsumm.nix { };
 
-  pomerium = callPackage ../servers/http/pomerium { };
   pomerium-cli = callPackage ../tools/security/pomerium-cli { };
 
   postgrey = callPackage ../servers/mail/postgrey { };
