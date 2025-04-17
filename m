From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pomerium: 0.28.0 -> 0.29.2
Date: Thu, 17 Apr 2025 04:37:01 +0000
Message-ID: <399381.patch.67f6094286c1@nixpkgs.nixlore.dev>
In-Reply-To: <399381@nixpkgs.nixlore.dev>
References: <399381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399381/commits/67f6094286c14d10ed2b91f5e2a0bb60de1f3e96
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...low-specification-of-external-binary.patch | 78 +++++++++----------
 pkgs/by-name/po/pomerium/package.json         |  2 +-
 pkgs/by-name/po/pomerium/package.nix          |  6 +-
 pkgs/by-name/po/pomerium/yarn-hash            |  2 +-
 4 files changed, 40 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/po/pomerium/0001-envoy-allow-specification-of-external-binary.patch b/pkgs/by-name/po/pomerium/0001-envoy-allow-specification-of-external-binary.patch
index cd1f3fb7421c..9dc1af812a03 100644
--- a/pkgs/by-name/po/pomerium/0001-envoy-allow-specification-of-external-binary.patch
+++ b/pkgs/by-name/po/pomerium/0001-envoy-allow-specification-of-external-binary.patch
@@ -1,63 +1,55 @@
-From 54e426127a35ea6c88bf0ba882f97f0712533ef5 Mon Sep 17 00:00:00 2001
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
 From: Morgan Helton <mhelton@gmail.com>
 Date: Sun, 26 May 2024 12:17:01 -0500
 Subject: [PATCH] envoy: allow specification of external binary
 
+Signed-off-by: Luke Granger-Brown <git@lukegb.com>
 ---
- pkg/envoy/envoy.go | 17 ++++++++++-------
- 1 file changed, 10 insertions(+), 7 deletions(-)
+ pkg/envoy/envoy.go | 23 +++++++++++++++++++----
+ 1 file changed, 19 insertions(+), 4 deletions(-)
 
 diff --git a/pkg/envoy/envoy.go b/pkg/envoy/envoy.go
-index 66cf71ae..8d81090e 100644
+index 8224f364..c739b294 100644
 --- a/pkg/envoy/envoy.go
 +++ b/pkg/envoy/envoy.go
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
+@@ -37,6 +37,8 @@ const (
  	configFileName = "envoy-config.yaml"
-+	workingDirectoryName = ".pomerium-envoy"
-+	embeddedEnvoyPermissions     fs.FileMode = 0o700
  )
  
 +var OverrideEnvoyPath = ""
 +
- type serverOptions struct {
- 	services string
- 	logLevel config.LogLevel
-@@ -59,17 +63,16 @@ type Server struct {
- 
- // NewServer creates a new server with traffic routed by envoy.
- func NewServer(ctx context.Context, src config.Source, builder *envoyconfig.Builder) (*Server, error) {
--	if err := preserveRlimitNofile(); err != nil {
--		log.Ctx(ctx).Debug().Err(err).Msg("couldn't preserve RLIMIT_NOFILE before starting Envoy")
--	}
-+	envoyPath := OverrideEnvoyPath
-+	wd := filepath.Join(os.TempDir(), workingDirectoryName)
+ // A Server is a pomerium proxy implemented via envoy.
+ type Server struct {
+ 	ServerOptions
+@@ -94,14 +96,27 @@ func NewServer(ctx context.Context, src config.Source, builder *envoyconfig.Buil
+ 		log.Ctx(ctx).Debug().Err(err).Msg("couldn't preserve RLIMIT_NOFILE before starting Envoy")
+ 	}
  
 -	envoyPath, err := Extract()
-+	err := os.MkdirAll(wd, embeddedEnvoyPermissions)
- 	if err != nil {
+-	if err != nil {
 -		return nil, fmt.Errorf("extracting envoy: %w", err)
-+		return nil, fmt.Errorf("error creating temporary working directory for envoy: %w", err)
++	var envoyPath string
++	var workDir string
++	if OverrideEnvoyPath != "" {
++		envoyPath = OverrideEnvoyPath
++		var err error
++		workDir, err = os.MkdirTemp("", "envoywd")
++		if err != nil {
++			return nil, fmt.Errorf("forming envoy working directory: %w", err)
++		}
++	} else {
++		var err error
++		envoyPath, err = Extract()
++		if err != nil {
++			return nil, fmt.Errorf("extracting envoy: %w", err)
++		}
++		workDir = path.Dir(envoyPath)
  	}
  
  	srv := &Server{
--		wd:        path.Dir(envoyPath),
-+		wd:        wd,
- 		builder:   builder,
- 		grpcPort:  src.GetConfig().GRPCPort,
- 		httpPort:  src.GetConfig().HTTPPort,
--- 
-2.47.0
-
+ 		ServerOptions: options,
+-		wd:            path.Dir(envoyPath),
++		wd:            workDir,
+ 		builder:       builder,
+ 		grpcPort:      src.GetConfig().GRPCPort,
+ 		httpPort:      src.GetConfig().HTTPPort,
diff --git a/pkgs/by-name/po/pomerium/package.json b/pkgs/by-name/po/pomerium/package.json
index 59e65c4fcbaa..eb48ee5cab7b 100644
--- a/pkgs/by-name/po/pomerium/package.json
+++ b/pkgs/by-name/po/pomerium/package.json
@@ -43,7 +43,7 @@
     "@types/react-dom": "^17.0.11",
     "@typescript-eslint/eslint-plugin": "^5.10.2",
     "@typescript-eslint/parser": "^5.59.11",
-    "esbuild": "^0.21.1",
+    "esbuild": "^0.25.0",
     "eslint": "7.32.0",
     "eslint-config-prettier": "^8.3.0",
     "eslint-plugin-react": "^7.28.0",
diff --git a/pkgs/by-name/po/pomerium/package.nix b/pkgs/by-name/po/pomerium/package.nix
index b19b8c130e3d..fdbd37352301 100644
--- a/pkgs/by-name/po/pomerium/package.nix
+++ b/pkgs/by-name/po/pomerium/package.nix
@@ -19,15 +19,15 @@ let
 in
 buildGo123Module rec {
   pname = "pomerium";
-  version = "0.28.0";
+  version = "0.29.2";
   src = fetchFromGitHub {
     owner = "pomerium";
     repo = "pomerium";
     rev = "v${version}";
-    hash = "sha256-Uj/mVklFRaoDNQjCFS5NW/AhSU+7V1XxPiZBAUuly7s=";
+    hash = "sha256-FortINGa0JNUxVeGiJ6i+cbmapMZeCXPY9hWox+Y49o=";
   };
 
-  vendorHash = "sha256-s6EZUZoGNBpy5RaLAPiCCCVFli+YzZ0PHJ/aH3s4APA=";
+  vendorHash = "sha256-K9LcGvANajoVKEDIswahD0mT5845qGZzafmWMKkVn8Q=";
 
   ui = mkYarnPackage {
     inherit version;
diff --git a/pkgs/by-name/po/pomerium/yarn-hash b/pkgs/by-name/po/pomerium/yarn-hash
index 6f871e034fe3..164160128670 100644
--- a/pkgs/by-name/po/pomerium/yarn-hash
+++ b/pkgs/by-name/po/pomerium/yarn-hash
@@ -1 +1 @@
-0bdrczn8mj5iidmba7xzkcyvsnwmbvcvrc1vgks2x4pxqbfyxaiv
+1fqb1bcsg0k6xazr6v19jav11fl99mm3p9w53hl5xflb974m2lg0
