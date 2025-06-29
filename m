From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] omnom: 0.3.0 -> 0.4.0
Date: Sun, 29 Jun 2025 12:11:10 +0000
Message-ID: <420968.patch.5875e2903bc1@nixpkgs.nixlore.dev>
In-Reply-To: <420968@nixpkgs.nixlore.dev>
References: <420968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420968/commits/5875e2903bc195fe0c6072b395f32f48a1b2ccdf
X-GitHub-Login: zax71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c9edecd5df313613f05e0d708d2e5670c326d52)
---
 .../omnom/0001-fix-minimal-go-version.patch   | 83 -------------------
 pkgs/by-name/om/omnom/package.nix             | 14 ++--
 2 files changed, 9 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/by-name/om/omnom/0001-fix-minimal-go-version.patch

diff --git a/pkgs/by-name/om/omnom/0001-fix-minimal-go-version.patch b/pkgs/by-name/om/omnom/0001-fix-minimal-go-version.patch
deleted file mode 100644
index 64f63f1bf6ff..000000000000
--- a/pkgs/by-name/om/omnom/0001-fix-minimal-go-version.patch
+++ /dev/null
@@ -1,83 +0,0 @@
-Bump the minimal Go version as some features require Go 1.17 and higher to work
-
----
- go.mod | 48 ++++++++++++++++++++++++++++++++++++++----------
- 1 file changed, 38 insertions(+), 10 deletions(-)
-
-diff --git a/go.mod b/go.mod
-index 1756ffe..81f7fa2 100644
---- a/go.mod
-+++ b/go.mod
-@@ -1,31 +1,59 @@
- module github.com/asciimoo/omnom
-
--go 1.15
-+go 1.17
-
- require (
--	github.com/boj/redistore v0.0.0-20180917114910-cd5dcc76aeff // indirect
--	github.com/bytedance/sonic v1.12.1 // indirect
--	github.com/gabriel-vasile/mimetype v1.4.5 // indirect
- 	github.com/gin-contrib/multitemplate v1.0.1
- 	github.com/gin-gonic/contrib v0.0.0-20240508051311-c1c6bf0061b0
- 	github.com/gin-gonic/gin v1.10.0
-+	github.com/spf13/cobra v1.8.1
-+	github.com/xhit/go-simple-mail/v2 v2.16.0
-+	golang.org/x/net v0.27.0
-+	gopkg.in/yaml.v2 v2.4.0
-+	gorm.io/driver/sqlite v1.5.6
-+	gorm.io/gorm v1.25.11
-+)
-+
-+require (
-+	github.com/boj/redistore v0.0.0-20180917114910-cd5dcc76aeff // indirect
-+	github.com/bytedance/sonic v1.12.1 // indirect
-+	github.com/bytedance/sonic/loader v0.2.0 // indirect
-+	github.com/cloudwego/base64x v0.1.4 // indirect
-+	github.com/cloudwego/iasm v0.2.0 // indirect
-+	github.com/gabriel-vasile/mimetype v1.4.5 // indirect
-+	github.com/gin-contrib/sse v0.1.0 // indirect
-+	github.com/go-playground/locales v0.14.1 // indirect
-+	github.com/go-playground/universal-translator v0.18.1 // indirect
- 	github.com/go-playground/validator/v10 v10.22.0 // indirect
- 	github.com/go-test/deep v1.1.1 // indirect
- 	github.com/goccy/go-json v0.10.3 // indirect
-+	github.com/gomodule/redigo v2.0.0+incompatible // indirect
-+	github.com/google/go-cmp v0.6.0 // indirect
- 	github.com/gorilla/context v1.1.2 // indirect
-+	github.com/gorilla/securecookie v1.1.2 // indirect
- 	github.com/gorilla/sessions v1.3.0 // indirect
-+	github.com/inconshreveable/mousetrap v1.1.0 // indirect
-+	github.com/jinzhu/inflection v1.0.0 // indirect
-+	github.com/jinzhu/now v1.1.5 // indirect
-+	github.com/json-iterator/go v1.1.12 // indirect
- 	github.com/klauspost/cpuid/v2 v2.2.8 // indirect
- 	github.com/kr/pretty v0.3.0 // indirect
-+	github.com/leodido/go-urn v1.4.0 // indirect
-+	github.com/mattn/go-isatty v0.0.20 // indirect
-+	github.com/mattn/go-sqlite3 v1.14.22 // indirect
-+	github.com/modern-go/concurrent v0.0.0-20180306012644-bacd9c7ef1dd // indirect
-+	github.com/modern-go/reflect2 v1.0.2 // indirect
-+	github.com/pelletier/go-toml/v2 v2.2.2 // indirect
- 	github.com/rogpeppe/go-internal v1.8.0 // indirect
--	github.com/spf13/cobra v1.8.1
-+	github.com/spf13/pflag v1.0.5 // indirect
- 	github.com/toorop/go-dkim v0.0.0-20240103092955-90b7d1423f92 // indirect
--	github.com/xhit/go-simple-mail/v2 v2.16.0
-+	github.com/twitchyliquid64/golang-asm v0.15.1 // indirect
-+	github.com/ugorji/go/codec v1.2.12 // indirect
- 	golang.org/x/arch v0.9.0 // indirect
--	golang.org/x/net v0.27.0
-+	golang.org/x/crypto v0.25.0 // indirect
- 	golang.org/x/sys v0.23.0 // indirect
-+	golang.org/x/text v0.16.0 // indirect
- 	google.golang.org/protobuf v1.34.2 // indirect
- 	gopkg.in/check.v1 v1.0.0-20201130134442-10cb98267c6c // indirect
--	gopkg.in/yaml.v2 v2.4.0
--	gorm.io/driver/sqlite v1.5.6
--	gorm.io/gorm v1.25.11
-+	gopkg.in/yaml.v3 v3.0.1 // indirect
- )
---
-2.45.2
-
diff --git a/pkgs/by-name/om/omnom/package.nix b/pkgs/by-name/om/omnom/package.nix
index 841ece5afa5a..d5a31028808e 100644
--- a/pkgs/by-name/om/omnom/package.nix
+++ b/pkgs/by-name/om/omnom/package.nix
@@ -13,22 +13,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "omnom";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "asciimoo";
     repo = "omnom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2D+hEOlyjCJQKnLBBO1cXeqTS/QUWraPWPtI8pCf9KM=";
+    hash = "sha256-xspzTRIYUJSdI2Z/FAS2ecLpEEmEVGIwlhjrS5Yxh2c=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-dsS5w8JXIwkneWScOFzLSDiXq+clgK+RdYiMw0+FnvY=";
+  vendorHash = "sha256-qOl6f83k91K7YNF7lBbL66lXb/XWbGHyXeN7ZTchsI8=";
 
   passthru.updateScript = nix-update-script { };
 
-  patches = [ ./0001-fix-minimal-go-version.patch ];
-
   nativeBuildInputs = [ makeWrapper ];
 
   ldflags = [
@@ -48,6 +46,12 @@ buildGoModule (finalAttrs: {
 
         nativeBuildInputs = [ zip ];
 
+        # Fix path for the `static` directory
+        postConfigure = ''
+          substituteInPlace webpack.config.js \
+          --replace-fail '"..", ".."' '".."'
+        '';
+
         postBuild = ''
           mkdir -p $out
 
