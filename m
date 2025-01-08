From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] openobserve: move to pkgs/by-name
Date: Wed, 08 Jan 2025 19:18:18 +0000
Message-ID: <372209.patch.627b3b3a7a21@nixpkgs.nixlore.dev>
In-Reply-To: <372209@nixpkgs.nixlore.dev>
References: <372209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372209/commits/627b3b3a7a21cfd7c30dba927ee42911e90eb4e1
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openobserve/build.rs.patch    |  29 +++++
 pkgs/by-name/op/openobserve/package.nix       | 114 ++++++++++++++++++
 .../monitoring/openobserve/build.rs.patch     |  29 -----
 .../openobserve/openobserve/build.rs.patch    |  29 -----
 .../openobserve/openobserve/package.nix       | 111 -----------------
 .../monitoring/openobserve/package.nix        | 114 ------------------
 pkgs/top-level/all-packages.nix               |   4 -
 7 files changed, 143 insertions(+), 287 deletions(-)
 create mode 100644 pkgs/by-name/op/openobserve/build.rs.patch
 create mode 100644 pkgs/by-name/op/openobserve/package.nix
 delete mode 100644 pkgs/servers/monitoring/openobserve/build.rs.patch
 delete mode 100644 pkgs/servers/monitoring/openobserve/openobserve/build.rs.patch
 delete mode 100644 pkgs/servers/monitoring/openobserve/openobserve/package.nix
 delete mode 100644 pkgs/servers/monitoring/openobserve/package.nix

diff --git a/pkgs/by-name/op/openobserve/build.rs.patch b/pkgs/by-name/op/openobserve/build.rs.patch
new file mode 100644
index 000000000000..1cfb91c7c12b
--- /dev/null
+++ b/pkgs/by-name/op/openobserve/build.rs.patch
@@ -0,0 +1,29 @@
+diff --git a/build.rs b/build.rs
+index 0f66ace..be74fad 100644
+--- a/build.rs
++++ b/build.rs
+@@ -99,24 +99,5 @@ fn main() -> Result<()> {
+         &["proto"],
+     )?;
+ 
+-    // build information
+-    let output = Command::new("git")
+-        .args(["describe", "--tags", "--abbrev=0"])
+-        .output()
+-        .unwrap();
+-    let git_tag = String::from_utf8(output.stdout).unwrap();
+-    println!("cargo:rustc-env=GIT_VERSION={git_tag}");
+-
+-    let output = Command::new("git")
+-        .args(["rev-parse", "HEAD"])
+-        .output()
+-        .unwrap();
+-    let git_commit = String::from_utf8(output.stdout).unwrap();
+-    println!("cargo:rustc-env=GIT_COMMIT_HASH={git_commit}");
+-
+-    let now: DateTime<Utc> = Utc::now();
+-    let build_date = now.to_rfc3339_opts(SecondsFormat::Secs, true);
+-    println!("cargo:rustc-env=GIT_BUILD_DATE={build_date}");
+-
+     Ok(())
+ }
diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
new file mode 100644
index 000000000000..6684c7d4f1e9
--- /dev/null
+++ b/pkgs/by-name/op/openobserve/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  protobuf,
+  bzip2,
+  oniguruma,
+  sqlite,
+  xz,
+  zlib,
+  zstd,
+  buildNpmPackage,
+  gitUpdater,
+}:
+
+let
+  version = "0.14.0";
+  src = fetchFromGitHub {
+    owner = "openobserve";
+    repo = "openobserve";
+    tag = "v${version}";
+    hash = "sha256-rTp+DkADqYkJg1zJog1yURE082V5kCqgid/oUd81SN8=";
+  };
+  web = buildNpmPackage {
+    inherit src version;
+    pname = "openobserve-ui";
+
+    sourceRoot = "${src.name}/web";
+
+    npmDepsHash = "sha256-awfQR1wZBX3ggmD0uJE9Fur4voPydeygrviRijKnBTE=";
+
+    preBuild = ''
+      # Patch vite config to not open the browser to visualize plugin composition
+      substituteInPlace vite.config.ts \
+        --replace "open: true" "open: false";
+    '';
+
+    env = {
+      NODE_OPTIONS = "--max-old-space-size=8192";
+      # cypress tries to download binaries otherwise
+      CYPRESS_INSTALL_BINARY = 0;
+    };
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/share
+      mv dist $out/share/openobserve-ui
+      runHook postInstall
+    '';
+  };
+in
+rustPlatform.buildRustPackage {
+  pname = "openobserve";
+  inherit version src;
+
+  patches = [
+    # prevent using git to determine version info during build time
+    ./build.rs.patch
+  ];
+
+  preBuild = ''
+    cp -r ${web}/share/openobserve-ui web/dist
+  '';
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-FWMUPghx9CxuzP7jFZYSIwZsylApWzQsfx8DuwS4GTo=";
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+
+  buildInputs = [
+    bzip2
+    oniguruma
+    sqlite
+    xz
+    zlib
+    zstd
+  ];
+
+  env = {
+    RUSTONIG_SYSTEM_LIBONIG = true;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+
+    RUSTC_BOOTSTRAP = 1; # uses experimental features
+
+    # the patched build.rs file sets these variables
+    GIT_VERSION = src.tag;
+    GIT_COMMIT_HASH = "builtByNix";
+    GIT_BUILD_DATE = "1970-01-01T00:00:00Z";
+  };
+
+  # requires network access or filesystem mutations
+  checkFlags = [
+    "--skip=handler::http::router::tests::test_get_proxy_routes"
+    "--skip=tests::e2e_test"
+  ];
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    ignoredVersions = "rc";
+  };
+
+  meta = {
+    description = "Cloud-native observability platform built specifically for logs, metrics, traces, analytics & realtime user-monitoring";
+    homepage = "https://github.com/openobserve/openobserve";
+    changelog = "https://github.com/openobserve/openobserve/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ happysalada ];
+    mainProgram = "openobserve";
+  };
+}
diff --git a/pkgs/servers/monitoring/openobserve/build.rs.patch b/pkgs/servers/monitoring/openobserve/build.rs.patch
deleted file mode 100644
index 1cfb91c7c12b..000000000000
--- a/pkgs/servers/monitoring/openobserve/build.rs.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/build.rs b/build.rs
-index 0f66ace..be74fad 100644
---- a/build.rs
-+++ b/build.rs
-@@ -99,24 +99,5 @@ fn main() -> Result<()> {
-         &["proto"],
-     )?;
- 
--    // build information
--    let output = Command::new("git")
--        .args(["describe", "--tags", "--abbrev=0"])
--        .output()
--        .unwrap();
--    let git_tag = String::from_utf8(output.stdout).unwrap();
--    println!("cargo:rustc-env=GIT_VERSION={git_tag}");
--
--    let output = Command::new("git")
--        .args(["rev-parse", "HEAD"])
--        .output()
--        .unwrap();
--    let git_commit = String::from_utf8(output.stdout).unwrap();
--    println!("cargo:rustc-env=GIT_COMMIT_HASH={git_commit}");
--
--    let now: DateTime<Utc> = Utc::now();
--    let build_date = now.to_rfc3339_opts(SecondsFormat::Secs, true);
--    println!("cargo:rustc-env=GIT_BUILD_DATE={build_date}");
--
-     Ok(())
- }
diff --git a/pkgs/servers/monitoring/openobserve/openobserve/build.rs.patch b/pkgs/servers/monitoring/openobserve/openobserve/build.rs.patch
deleted file mode 100644
index 1cfb91c7c12b..000000000000
--- a/pkgs/servers/monitoring/openobserve/openobserve/build.rs.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/build.rs b/build.rs
-index 0f66ace..be74fad 100644
---- a/build.rs
-+++ b/build.rs
-@@ -99,24 +99,5 @@ fn main() -> Result<()> {
-         &["proto"],
-     )?;
- 
--    // build information
--    let output = Command::new("git")
--        .args(["describe", "--tags", "--abbrev=0"])
--        .output()
--        .unwrap();
--    let git_tag = String::from_utf8(output.stdout).unwrap();
--    println!("cargo:rustc-env=GIT_VERSION={git_tag}");
--
--    let output = Command::new("git")
--        .args(["rev-parse", "HEAD"])
--        .output()
--        .unwrap();
--    let git_commit = String::from_utf8(output.stdout).unwrap();
--    println!("cargo:rustc-env=GIT_COMMIT_HASH={git_commit}");
--
--    let now: DateTime<Utc> = Utc::now();
--    let build_date = now.to_rfc3339_opts(SecondsFormat::Secs, true);
--    println!("cargo:rustc-env=GIT_BUILD_DATE={build_date}");
--
-     Ok(())
- }
diff --git a/pkgs/servers/monitoring/openobserve/openobserve/package.nix b/pkgs/servers/monitoring/openobserve/openobserve/package.nix
deleted file mode 100644
index 99b8ed0b4211..000000000000
--- a/pkgs/servers/monitoring/openobserve/openobserve/package.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  protobuf,
-  bzip2,
-  oniguruma,
-  sqlite,
-  xz,
-  zlib,
-  zstd,
-  buildNpmPackage,
-  nix-update-script,
-}:
-
-let
-  version = "0.14.0";
-  src = fetchFromGitHub {
-    owner = "openobserve";
-    repo = "openobserve";
-    tag = "v${version}";
-    hash = "sha256-rTp+DkADqYkJg1zJog1yURE082V5kCqgid/oUd81SN8=";
-  };
-  web = buildNpmPackage {
-    inherit src version;
-    pname = "openobserve-ui";
-
-    sourceRoot = "${src.name}/web";
-
-    npmDepsHash = "sha256-awfQR1wZBX3ggmD0uJE9Fur4voPydeygrviRijKnBTE=";
-
-    preBuild = ''
-      # Patch vite config to not open the browser to visualize plugin composition
-      substituteInPlace vite.config.ts \
-        --replace "open: true" "open: false";
-    '';
-
-    env = {
-      NODE_OPTIONS = "--max-old-space-size=8192";
-      # cypress tries to download binaries otherwise
-      CYPRESS_INSTALL_BINARY = 0;
-    };
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out/share
-      mv dist $out/share/openobserve-ui
-      runHook postInstall
-    '';
-  };
-in
-rustPlatform.buildRustPackage {
-  pname = "openobserve";
-  inherit version src;
-
-  patches = [
-    # prevent using git to determine version info during build time
-    ./build.rs.patch
-  ];
-
-  preBuild = ''
-    cp -r ${web}/share/openobserve-ui web/dist
-  '';
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-FWMUPghx9CxuzP7jFZYSIwZsylApWzQsfx8DuwS4GTo=";
-
-  nativeBuildInputs = [
-    pkg-config
-    protobuf
-  ];
-
-  buildInputs = [
-    bzip2
-    oniguruma
-    sqlite
-    xz
-    zlib
-    zstd
-  ];
-
-  env = {
-    RUSTONIG_SYSTEM_LIBONIG = true;
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-
-    RUSTC_BOOTSTRAP = 1; # uses experimental features
-
-    # the patched build.rs file sets these variables
-    GIT_VERSION = src.tag;
-    GIT_COMMIT_HASH = "builtByNix";
-    GIT_BUILD_DATE = "1970-01-01T00:00:00Z";
-  };
-
-  # requires network access or filesystem mutations
-  checkFlags = [
-    "--skip=handler::http::router::tests::test_get_proxy_routes"
-    "--skip=tests::e2e_test"
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Cloud-native observability platform built specifically for logs, metrics, traces, analytics & realtime user-monitoring";
-    homepage = "https://github.com/openobserve/openobserve";
-    changelog = "https://github.com/openobserve/openobserve/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ happysalada ];
-    mainProgram = "openobserve";
-  };
-}
diff --git a/pkgs/servers/monitoring/openobserve/package.nix b/pkgs/servers/monitoring/openobserve/package.nix
deleted file mode 100644
index 6684c7d4f1e9..000000000000
--- a/pkgs/servers/monitoring/openobserve/package.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  protobuf,
-  bzip2,
-  oniguruma,
-  sqlite,
-  xz,
-  zlib,
-  zstd,
-  buildNpmPackage,
-  gitUpdater,
-}:
-
-let
-  version = "0.14.0";
-  src = fetchFromGitHub {
-    owner = "openobserve";
-    repo = "openobserve";
-    tag = "v${version}";
-    hash = "sha256-rTp+DkADqYkJg1zJog1yURE082V5kCqgid/oUd81SN8=";
-  };
-  web = buildNpmPackage {
-    inherit src version;
-    pname = "openobserve-ui";
-
-    sourceRoot = "${src.name}/web";
-
-    npmDepsHash = "sha256-awfQR1wZBX3ggmD0uJE9Fur4voPydeygrviRijKnBTE=";
-
-    preBuild = ''
-      # Patch vite config to not open the browser to visualize plugin composition
-      substituteInPlace vite.config.ts \
-        --replace "open: true" "open: false";
-    '';
-
-    env = {
-      NODE_OPTIONS = "--max-old-space-size=8192";
-      # cypress tries to download binaries otherwise
-      CYPRESS_INSTALL_BINARY = 0;
-    };
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out/share
-      mv dist $out/share/openobserve-ui
-      runHook postInstall
-    '';
-  };
-in
-rustPlatform.buildRustPackage {
-  pname = "openobserve";
-  inherit version src;
-
-  patches = [
-    # prevent using git to determine version info during build time
-    ./build.rs.patch
-  ];
-
-  preBuild = ''
-    cp -r ${web}/share/openobserve-ui web/dist
-  '';
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-FWMUPghx9CxuzP7jFZYSIwZsylApWzQsfx8DuwS4GTo=";
-
-  nativeBuildInputs = [
-    pkg-config
-    protobuf
-  ];
-
-  buildInputs = [
-    bzip2
-    oniguruma
-    sqlite
-    xz
-    zlib
-    zstd
-  ];
-
-  env = {
-    RUSTONIG_SYSTEM_LIBONIG = true;
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-
-    RUSTC_BOOTSTRAP = 1; # uses experimental features
-
-    # the patched build.rs file sets these variables
-    GIT_VERSION = src.tag;
-    GIT_COMMIT_HASH = "builtByNix";
-    GIT_BUILD_DATE = "1970-01-01T00:00:00Z";
-  };
-
-  # requires network access or filesystem mutations
-  checkFlags = [
-    "--skip=handler::http::router::tests::test_get_proxy_routes"
-    "--skip=tests::e2e_test"
-  ];
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-    ignoredVersions = "rc";
-  };
-
-  meta = {
-    description = "Cloud-native observability platform built specifically for logs, metrics, traces, analytics & realtime user-monitoring";
-    homepage = "https://github.com/openobserve/openobserve";
-    changelog = "https://github.com/openobserve/openobserve/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ happysalada ];
-    mainProgram = "openobserve";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6551782eb7c0..cd1a3db79f56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4487,10 +4487,6 @@ with pkgs;
 
   onetun = callPackage ../tools/networking/onetun { };
 
-  openobserve = darwin.apple_sdk_11_0.callPackage ../servers/monitoring/openobserve {
-    apple_sdk = darwin.apple_sdk_11_0;
-  };
-
   ofono-phonesim = libsForQt5.callPackage ../development/tools/ofono-phonesim { };
 
   ola = callPackage ../applications/misc/ola {
