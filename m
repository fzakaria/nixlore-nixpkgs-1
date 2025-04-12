From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mitm-cache: Migrate to by-name
Date: Sat, 12 Apr 2025 16:04:49 +0000
Message-ID: <398173.patch.1937c457d384@nixpkgs.nixlore.dev>
In-Reply-To: <398173@nixpkgs.nixlore.dev>
References: <398173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398173/commits/1937c457d384b6435c4e72a1a66f390cbcd22c9f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/mitm-cache/default.nix   | 45 -------------
 pkgs/build-support/mitm-cache/fetch.nix     | 72 ---------------------
 pkgs/build-support/mitm-cache/setup-hook.sh | 21 ------
 pkgs/by-name/mi/mitm-cache/fetch.nix        | 72 +++++++++++++++++++++
 pkgs/by-name/mi/mitm-cache/package.nix      | 45 +++++++++++++
 pkgs/by-name/mi/mitm-cache/setup-hook.sh    | 21 ++++++
 pkgs/top-level/all-packages.nix             |  4 --
 7 files changed, 138 insertions(+), 142 deletions(-)
 delete mode 100644 pkgs/build-support/mitm-cache/default.nix
 delete mode 100644 pkgs/build-support/mitm-cache/fetch.nix
 delete mode 100644 pkgs/build-support/mitm-cache/setup-hook.sh
 create mode 100644 pkgs/by-name/mi/mitm-cache/fetch.nix
 create mode 100644 pkgs/by-name/mi/mitm-cache/package.nix
 create mode 100644 pkgs/by-name/mi/mitm-cache/setup-hook.sh

diff --git a/pkgs/build-support/mitm-cache/default.nix b/pkgs/build-support/mitm-cache/default.nix
deleted file mode 100644
index e3f89bacf54c..000000000000
--- a/pkgs/build-support/mitm-cache/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  callPackage,
-  rustPlatform,
-  replaceVars,
-  openssl,
-  Security,
-  python3Packages,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "mitm-cache";
-  version = "0.1.2";
-
-  src = fetchFromGitHub {
-    owner = "chayleaf";
-    repo = "mitm-cache";
-    rev = "v${version}";
-    hash = "sha256-eY8mgmQB8wXQ7YJbLvdjXEEgGD+/RDywjvehJYf7ckE=";
-  };
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    Security
-  ];
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-DTPlPCumkVI2naYoNdO8T3pQNSawBA0FZ9LxVpqKqN0=";
-
-  setupHook = replaceVars ./setup-hook.sh {
-    inherit openssl;
-    ephemeral_port_reserve = python3Packages.ephemeral-port-reserve;
-  };
-
-  passthru.fetch = callPackage ./fetch.nix { };
-
-  meta = with lib; {
-    description = "A MITM caching proxy for use in nixpkgs";
-    homepage = "https://github.com/chayleaf/mitm-cache#readme";
-    license = licenses.mit;
-    maintainers = with maintainers; [ chayleaf ];
-    mainProgram = "mitm-cache";
-  };
-}
diff --git a/pkgs/build-support/mitm-cache/fetch.nix b/pkgs/build-support/mitm-cache/fetch.nix
deleted file mode 100644
index fb8798c43bc2..000000000000
--- a/pkgs/build-support/mitm-cache/fetch.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  fetchurl,
-  runCommand,
-  writeText,
-}:
-
-{
-  name ? "deps",
-  data,
-  dontFixup ? true,
-  ...
-}@attrs:
-
-let
-  data' = builtins.removeAttrs (if builtins.isPath data then lib.importJSON data else data) [
-    "!version"
-  ];
-
-  urlToPath =
-    url:
-    if lib.hasPrefix "https://" url then
-      (
-        let
-          url' = lib.drop 2 (lib.splitString "/" url);
-        in
-        "https/${builtins.concatStringsSep "/" url'}"
-      )
-    else
-      builtins.replaceStrings [ "://" ] [ "/" ] url;
-  code =
-    ''
-      mkdir -p "$out"
-      cd "$out"
-    ''
-    + builtins.concatStringsSep "" (
-      lib.mapAttrsToList (
-        url: info:
-        let
-          key = builtins.head (builtins.attrNames info);
-          val = info.${key};
-          path = urlToPath url;
-          name = baseNameOf path;
-          source =
-            {
-              redirect = "$out/${urlToPath val}";
-              hash = fetchurl {
-                inherit url;
-                hash = val;
-              };
-              text = writeText name val;
-            }
-            .${key} or (throw "Unknown key: ${url}");
-        in
-        ''
-          mkdir -p "${dirOf path}"
-          ln -s "${source}" "${path}"
-        ''
-      ) data'
-    );
-in
-runCommand name (
-  builtins.removeAttrs attrs [
-    "name"
-    "data"
-  ]
-  // {
-    passthru = (attrs.passthru or { }) // {
-      data = writeText "deps.json" (builtins.toJSON data);
-    };
-  }
-) code
diff --git a/pkgs/build-support/mitm-cache/setup-hook.sh b/pkgs/build-support/mitm-cache/setup-hook.sh
deleted file mode 100644
index 219674eb9ea4..000000000000
--- a/pkgs/build-support/mitm-cache/setup-hook.sh
+++ /dev/null
@@ -1,21 +0,0 @@
-mitmCacheConfigureHook() {
-    if [ -d "$mitmCache" ] && [ -z "$MITM_CACHE_CERT_DIR" ]; then
-        MITM_CACHE_CERT_DIR="$(mktemp -d)"
-        pushd "$MITM_CACHE_CERT_DIR"
-        MITM_CACHE_CA="$MITM_CACHE_CERT_DIR/ca.cer"
-        @openssl@/bin/openssl genrsa -out ca.key 2048
-        @openssl@/bin/openssl req -x509 -new -nodes -key ca.key -sha256 -days 1 -out ca.cer -subj "/C=AL/ST=a/L=a/O=a/OU=a/CN=example.org"
-        MITM_CACHE_HOST="127.0.0.1"
-        MITM_CACHE_PORT="${mitmCachePort:-$(@ephemeral_port_reserve@/bin/ephemeral-port-reserve "$MITM_CACHE_HOST")}"
-        MITM_CACHE_ADDRESS="$MITM_CACHE_HOST:$MITM_CACHE_PORT"
-        export http_proxy="$MITM_CACHE_ADDRESS"
-        export https_proxy="$MITM_CACHE_ADDRESS"
-        export SSL_CERT_FILE="$MITM_CACHE_CA"
-        export NIX_SSL_CERT_FILE="$MITM_CACHE_CA"
-        mitm-cache -l"$MITM_CACHE_ADDRESS" replay "$mitmCache" >/dev/null 2>/dev/null &
-        popd
-    fi
-}
-
-# prepend it so any other configure hooks can use the generated root CA
-preConfigureHooks=(mitmCacheConfigureHook "${preConfigureHooks[@]}")
diff --git a/pkgs/by-name/mi/mitm-cache/fetch.nix b/pkgs/by-name/mi/mitm-cache/fetch.nix
new file mode 100644
index 000000000000..fb8798c43bc2
--- /dev/null
+++ b/pkgs/by-name/mi/mitm-cache/fetch.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  fetchurl,
+  runCommand,
+  writeText,
+}:
+
+{
+  name ? "deps",
+  data,
+  dontFixup ? true,
+  ...
+}@attrs:
+
+let
+  data' = builtins.removeAttrs (if builtins.isPath data then lib.importJSON data else data) [
+    "!version"
+  ];
+
+  urlToPath =
+    url:
+    if lib.hasPrefix "https://" url then
+      (
+        let
+          url' = lib.drop 2 (lib.splitString "/" url);
+        in
+        "https/${builtins.concatStringsSep "/" url'}"
+      )
+    else
+      builtins.replaceStrings [ "://" ] [ "/" ] url;
+  code =
+    ''
+      mkdir -p "$out"
+      cd "$out"
+    ''
+    + builtins.concatStringsSep "" (
+      lib.mapAttrsToList (
+        url: info:
+        let
+          key = builtins.head (builtins.attrNames info);
+          val = info.${key};
+          path = urlToPath url;
+          name = baseNameOf path;
+          source =
+            {
+              redirect = "$out/${urlToPath val}";
+              hash = fetchurl {
+                inherit url;
+                hash = val;
+              };
+              text = writeText name val;
+            }
+            .${key} or (throw "Unknown key: ${url}");
+        in
+        ''
+          mkdir -p "${dirOf path}"
+          ln -s "${source}" "${path}"
+        ''
+      ) data'
+    );
+in
+runCommand name (
+  builtins.removeAttrs attrs [
+    "name"
+    "data"
+  ]
+  // {
+    passthru = (attrs.passthru or { }) // {
+      data = writeText "deps.json" (builtins.toJSON data);
+    };
+  }
+) code
diff --git a/pkgs/by-name/mi/mitm-cache/package.nix b/pkgs/by-name/mi/mitm-cache/package.nix
new file mode 100644
index 000000000000..e3f89bacf54c
--- /dev/null
+++ b/pkgs/by-name/mi/mitm-cache/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  callPackage,
+  rustPlatform,
+  replaceVars,
+  openssl,
+  Security,
+  python3Packages,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mitm-cache";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "chayleaf";
+    repo = "mitm-cache";
+    rev = "v${version}";
+    hash = "sha256-eY8mgmQB8wXQ7YJbLvdjXEEgGD+/RDywjvehJYf7ckE=";
+  };
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    Security
+  ];
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-DTPlPCumkVI2naYoNdO8T3pQNSawBA0FZ9LxVpqKqN0=";
+
+  setupHook = replaceVars ./setup-hook.sh {
+    inherit openssl;
+    ephemeral_port_reserve = python3Packages.ephemeral-port-reserve;
+  };
+
+  passthru.fetch = callPackage ./fetch.nix { };
+
+  meta = with lib; {
+    description = "A MITM caching proxy for use in nixpkgs";
+    homepage = "https://github.com/chayleaf/mitm-cache#readme";
+    license = licenses.mit;
+    maintainers = with maintainers; [ chayleaf ];
+    mainProgram = "mitm-cache";
+  };
+}
diff --git a/pkgs/by-name/mi/mitm-cache/setup-hook.sh b/pkgs/by-name/mi/mitm-cache/setup-hook.sh
new file mode 100644
index 000000000000..219674eb9ea4
--- /dev/null
+++ b/pkgs/by-name/mi/mitm-cache/setup-hook.sh
@@ -0,0 +1,21 @@
+mitmCacheConfigureHook() {
+    if [ -d "$mitmCache" ] && [ -z "$MITM_CACHE_CERT_DIR" ]; then
+        MITM_CACHE_CERT_DIR="$(mktemp -d)"
+        pushd "$MITM_CACHE_CERT_DIR"
+        MITM_CACHE_CA="$MITM_CACHE_CERT_DIR/ca.cer"
+        @openssl@/bin/openssl genrsa -out ca.key 2048
+        @openssl@/bin/openssl req -x509 -new -nodes -key ca.key -sha256 -days 1 -out ca.cer -subj "/C=AL/ST=a/L=a/O=a/OU=a/CN=example.org"
+        MITM_CACHE_HOST="127.0.0.1"
+        MITM_CACHE_PORT="${mitmCachePort:-$(@ephemeral_port_reserve@/bin/ephemeral-port-reserve "$MITM_CACHE_HOST")}"
+        MITM_CACHE_ADDRESS="$MITM_CACHE_HOST:$MITM_CACHE_PORT"
+        export http_proxy="$MITM_CACHE_ADDRESS"
+        export https_proxy="$MITM_CACHE_ADDRESS"
+        export SSL_CERT_FILE="$MITM_CACHE_CA"
+        export NIX_SSL_CERT_FILE="$MITM_CACHE_CA"
+        mitm-cache -l"$MITM_CACHE_ADDRESS" replay "$mitmCache" >/dev/null 2>/dev/null &
+        popd
+    fi
+}
+
+# prepend it so any other configure hooks can use the generated root CA
+preConfigureHooks=(mitmCacheConfigureHook "${preConfigureHooks[@]}")
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 729df4dba04c..0f5e9d74a366 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -949,10 +949,6 @@ with pkgs;
 
   makeHardcodeGsettingsPatch = callPackage ../build-support/make-hardcode-gsettings-patch { };
 
-  mitm-cache = callPackage ../build-support/mitm-cache {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   # intended to be used like nix-build -E 'with import <nixpkgs> { }; enableDebugging fooPackage'
   enableDebugging = pkg: pkg.override { stdenv = stdenvAdapters.keepDebugInfo pkg.stdenv; };
 
