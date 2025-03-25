From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librechat: init at 0.7.7
Date: Tue, 25 Mar 2025 17:02:41 +0000
Message-ID: <393133.patch.c41f2599178e@nixpkgs.nixlore.dev>
In-Reply-To: <393133@nixpkgs.nixlore.dev>
References: <393133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393133/commits/c41f2599178ee6709681e7884aac172a86ddc6bd
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librechat/0001-npm-pack.patch | 20 +++++
 pkgs/by-name/li/librechat/0002-logs.patch     | 26 +++++++
 .../li/librechat/0003-upload-paths.patch      | 20 +++++
 pkgs/by-name/li/librechat/package.nix         | 73 +++++++++++++++++++
 4 files changed, 139 insertions(+)
 create mode 100644 pkgs/by-name/li/librechat/0001-npm-pack.patch
 create mode 100644 pkgs/by-name/li/librechat/0002-logs.patch
 create mode 100644 pkgs/by-name/li/librechat/0003-upload-paths.patch
 create mode 100644 pkgs/by-name/li/librechat/package.nix

diff --git a/pkgs/by-name/li/librechat/0001-npm-pack.patch b/pkgs/by-name/li/librechat/0001-npm-pack.patch
new file mode 100644
index 000000000000..880c67d03c2e
--- /dev/null
+++ b/pkgs/by-name/li/librechat/0001-npm-pack.patch
@@ -0,0 +1,20 @@
+diff --git a/package.json b/package.json
+index 2131951..91e4846 100644
+--- a/package.json
++++ b/package.json
+@@ -114,5 +114,15 @@
+       "admin/",
+       "packages/"
+     ]
++  },
++  "files": [
++    "api",
++    "client/dist",
++    "packages/data-provider",
++    "packages/data-schemas",
++    "packages/mcp"
++  ],
++  "bin": {
++    "librechat-server": "api/server/index.js"
+   }
+ }
diff --git a/pkgs/by-name/li/librechat/0002-logs.patch b/pkgs/by-name/li/librechat/0002-logs.patch
new file mode 100644
index 000000000000..64cc268277c3
--- /dev/null
+++ b/pkgs/by-name/li/librechat/0002-logs.patch
@@ -0,0 +1,26 @@
+diff --git a/api/config/meiliLogger.js b/api/config/meiliLogger.js
+index 195b387..d445e54 100644
+--- a/api/config/meiliLogger.js
++++ b/api/config/meiliLogger.js
+@@ -2,7 +2,7 @@ const path = require('path');
+ const winston = require('winston');
+ require('winston-daily-rotate-file');
+ 
+-const logDir = path.join(__dirname, '..', 'logs');
++const logDir = path.join('.', 'logs');
+ 
+ const { NODE_ENV } = process.env;
+ 
+diff --git a/api/config/winston.js b/api/config/winston.js
+index 8f51b99..2ebd041 100644
+--- a/api/config/winston.js
++++ b/api/config/winston.js
+@@ -3,7 +3,7 @@ const winston = require('winston');
+ require('winston-daily-rotate-file');
+ const { redactFormat, redactMessage, debugTraverse, jsonTruncateFormat } = require('./parsers');
+ 
+-const logDir = path.join(__dirname, '..', 'logs');
++const logDir = path.join('.', 'logs');
+ 
+ const { NODE_ENV, DEBUG_LOGGING = true, DEBUG_CONSOLE = false, CONSOLE_JSON = false } = process.env;
+ 
\ No newline at end of file
diff --git a/pkgs/by-name/li/librechat/0003-upload-paths.patch b/pkgs/by-name/li/librechat/0003-upload-paths.patch
new file mode 100644
index 000000000000..50ec5380c545
--- /dev/null
+++ b/pkgs/by-name/li/librechat/0003-upload-paths.patch
@@ -0,0 +1,20 @@
+diff --git a/api/config/paths.js b/api/config/paths.js
+index 165e9e6..fc85083 100644
+--- a/api/config/paths.js
++++ b/api/config/paths.js
+@@ -2,13 +2,13 @@ const path = require('path');
+ 
+ module.exports = {
+   root: path.resolve(__dirname, '..', '..'),
+-  uploads: path.resolve(__dirname, '..', '..', 'uploads'),
++  uploads: path.resolve('.', 'uploads'),
+   clientPath: path.resolve(__dirname, '..', '..', 'client'),
+   dist: path.resolve(__dirname, '..', '..', 'client', 'dist'),
+   publicPath: path.resolve(__dirname, '..', '..', 'client', 'public'),
+   fonts: path.resolve(__dirname, '..', '..', 'client', 'public', 'fonts'),
+   assets: path.resolve(__dirname, '..', '..', 'client', 'public', 'assets'),
+-  imageOutput: path.resolve(__dirname, '..', '..', 'client', 'public', 'images'),
++  imageOutput: path.resolve('.', 'images'),
+   structuredTools: path.resolve(__dirname, '..', 'app', 'clients', 'tools', 'structured'),
+   pluginManifest: path.resolve(__dirname, '..', 'app', 'clients', 'tools', 'manifest.json'),
+ };
diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
new file mode 100644
index 000000000000..05fec51cc6d8
--- /dev/null
+++ b/pkgs/by-name/li/librechat/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  pkg-config,
+  node-gyp,
+  vips,
+  nix-update-script,
+}:
+
+buildNpmPackage rec {
+  pname = "librechat";
+  version = "0.7.7";
+
+  src = fetchFromGitHub {
+    owner = "danny-avila";
+    repo = "LibreChat";
+    tag = "v${version}";
+    hash = "sha256-U0yIoJt7wE4a7WbryN7hheLRFTRVol5qawIrmKte41M=";
+  };
+
+  patches = [
+    # `buildNpmPackage` relies on `npm pack`, which only includes files explicitly
+    # listed in the project's package.json `files` array if this property is set.
+    # LibreChat does not set this property, but we can avoid packaging the whole
+    # workspace by simply adding the relevant paths here ourselves.
+    # Also, we set the `bin` property to the server script to benefit from the
+    # auto-generated wrapper.
+    ./0001-npm-pack.patch
+    # LibreChat tries writing logs to the package directory, which is immutable
+    # in our case. We patch the log directory to target the current working directory
+    # instead, which in case of NixOS will be the service's data directory.
+    ./0002-logs.patch
+    # Similarly to the logs, user uploads are by default written to the package
+    # directory as well. Again, we patch this to be relative to the current working
+    # directory instead.
+    ./0003-upload-paths.patch
+  ];
+
+  npmDepsHash = "sha256-r06Hcdxa7pYMqIvNWP4VclJ4woiPd9kJxEmQO88i8J8=";
+
+  nativeBuildInputs = [
+    pkg-config
+    node-gyp
+  ];
+
+  buildInputs = [
+    vips
+  ];
+
+  # required for sharp
+  makeCacheWritable = true;
+
+  npmBuildScript = "frontend";
+  npmPruneFlags = [ "--omit=dev" ];
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^v(\\d+\\.\\d+\\.\\d+)$"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Open-source app for all your AI conversations, fully customizable and compatible with any AI provider";
+    homepage = "https://github.com/danny-avila/LibreChat";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ niklaskorz ];
+    mainProgram = "librechat-server";
+  };
+}
