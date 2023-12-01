From: "lcscosta" <lcscosta@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Rename default.nix to package.nix
Date: Fri, 01 Dec 2023 17:43:35 +0000
Message-ID: <271493.patch.de84b392abf7@nixpkgs.nixlore.dev>
In-Reply-To: <271493@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493/commits/de84b392abf7e3d9dd33be0db3a1074688ce00fe
X-GitHub-Login: lcscosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/en-croissant/default.nix | 110 -----------------------
 pkgs/by-name/en/en-croissant/package.nix | 110 +++++++++++++++++++++++
 2 files changed, 110 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/by-name/en/en-croissant/default.nix
 create mode 100644 pkgs/by-name/en/en-croissant/package.nix

diff --git a/pkgs/by-name/en/en-croissant/default.nix b/pkgs/by-name/en/en-croissant/default.nix
deleted file mode 100644
index f7dcc2cbe818..000000000000
--- a/pkgs/by-name/en/en-croissant/default.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, stdenvNoCC
-, jq
-, moreutils
-, nodePackages
-, cacert
-, rustPlatform
-, cargo
-, rustc
-, cargo-tauri
-, pkg-config
-, openssl
-, libsoup
-, wrapGAppsHook
-, gtk3
-, webkitgtk
-}:
-
-stdenv.mkDerivation rec {
-  pname = "en-croissant";
-  version = "0.8.0";
-
-  src = fetchFromGitHub {
-    owner = "franciscoBSalgueiro";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-imM7sPV2Yfmi2N/YqOhbiVRBGE/bzuIaqHI0aBHLmTU=";
-  };
-
-  sourceRoot = "${src.name}/src-tauri";
-
-  pnpm-deps = stdenvNoCC.mkDerivation {
-    pname = "${pname}-pnpm-deps";
-    inherit src version;
-
-    nativeBuildInputs = [
-      jq
-      moreutils
-      nodePackages.pnpm
-      cacert
-    ];
-
-    installPhase = ''
-      export HOME=$(mktemp -d)
-      pnpm config set store-dir $out
-      # use --frozen-lockfile to avoid checking git deps
-      pnpm install --frozen-lockfile
-
-      # Remove timestamp and sort the json files
-      rm -rf $out/v3/tmp
-      for f in $(find $out -name "*.json"); do
-        sed -i -E -e 's/"checkedAt":[0-9]+,//g' $f
-        jq --sort-keys . $f | sponge $f
-      done
-    '';
-
-    dontFixup = true;
-    outputHashMode = "recursive";
-    outputHash = "sha256-DTsT30o2BcXqqQW7uKtIexGoPT1KTxqPgDxOh+16olY=";
-  };
-
-  cargoDeps = rustPlatform.importCargoLock {
-    lockFile = ./Cargo.lock;
-    outputHashes = {
-      "specta-2.0.0-rc.5" = "sha256-ddavOnvUg1LwPJDBIrwydJKYU2E1d5SwHNF6InMvphQ=";
-      "tauri-plugin-log-0.0.0" = "sha256-vNX3Sv3AcmaoejC7ulkznXmWLmjKVtL2z40cQ6fPjWM=";
-    };
-  };
-
-  nativeBuildInputs = [
-    rustPlatform.cargoSetupHook
-    cargo
-    rustc
-    cargo-tauri
-    wrapGAppsHook
-    nodePackages.pnpm
-    pkg-config
-  ];
-
-  buildInputs = [
-    gtk3
-    openssl
-    libsoup
-    webkitgtk
-  ];
-
-  preBuild = ''
-    export HOME=$(mktemp -d)
-    pnpm config set store-dir ${pnpm-deps}
-    chmod +w ..
-    pnpm install --frozen-lockfile
-    cargo tauri build -b deb
-  '';
-
-  preInstall = ''
-    mv target/release/bundle/deb/*/data/usr/ $out
-  '';
-
-  meta = with lib; {
-    description = "A Modern Chess Database";
-    homepage = "https://github.com/franciscoBSalgueiro/en-croissant/";
-    maintainers = [ maintainers.lcscosta ];
-    license = licenses.gpl3;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    platforms = platforms.linux;
-    mainProgram = "en-croissant";
-  };
-}
diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
new file mode 100644
index 000000000000..f7dcc2cbe818
--- /dev/null
+++ b/pkgs/by-name/en/en-croissant/package.nix
@@ -0,0 +1,110 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, stdenvNoCC
+, jq
+, moreutils
+, nodePackages
+, cacert
+, rustPlatform
+, cargo
+, rustc
+, cargo-tauri
+, pkg-config
+, openssl
+, libsoup
+, wrapGAppsHook
+, gtk3
+, webkitgtk
+}:
+
+stdenv.mkDerivation rec {
+  pname = "en-croissant";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "franciscoBSalgueiro";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-imM7sPV2Yfmi2N/YqOhbiVRBGE/bzuIaqHI0aBHLmTU=";
+  };
+
+  sourceRoot = "${src.name}/src-tauri";
+
+  pnpm-deps = stdenvNoCC.mkDerivation {
+    pname = "${pname}-pnpm-deps";
+    inherit src version;
+
+    nativeBuildInputs = [
+      jq
+      moreutils
+      nodePackages.pnpm
+      cacert
+    ];
+
+    installPhase = ''
+      export HOME=$(mktemp -d)
+      pnpm config set store-dir $out
+      # use --frozen-lockfile to avoid checking git deps
+      pnpm install --frozen-lockfile
+
+      # Remove timestamp and sort the json files
+      rm -rf $out/v3/tmp
+      for f in $(find $out -name "*.json"); do
+        sed -i -E -e 's/"checkedAt":[0-9]+,//g' $f
+        jq --sort-keys . $f | sponge $f
+      done
+    '';
+
+    dontFixup = true;
+    outputHashMode = "recursive";
+    outputHash = "sha256-DTsT30o2BcXqqQW7uKtIexGoPT1KTxqPgDxOh+16olY=";
+  };
+
+  cargoDeps = rustPlatform.importCargoLock {
+    lockFile = ./Cargo.lock;
+    outputHashes = {
+      "specta-2.0.0-rc.5" = "sha256-ddavOnvUg1LwPJDBIrwydJKYU2E1d5SwHNF6InMvphQ=";
+      "tauri-plugin-log-0.0.0" = "sha256-vNX3Sv3AcmaoejC7ulkznXmWLmjKVtL2z40cQ6fPjWM=";
+    };
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    cargo-tauri
+    wrapGAppsHook
+    nodePackages.pnpm
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk3
+    openssl
+    libsoup
+    webkitgtk
+  ];
+
+  preBuild = ''
+    export HOME=$(mktemp -d)
+    pnpm config set store-dir ${pnpm-deps}
+    chmod +w ..
+    pnpm install --frozen-lockfile
+    cargo tauri build -b deb
+  '';
+
+  preInstall = ''
+    mv target/release/bundle/deb/*/data/usr/ $out
+  '';
+
+  meta = with lib; {
+    description = "A Modern Chess Database";
+    homepage = "https://github.com/franciscoBSalgueiro/en-croissant/";
+    maintainers = [ maintainers.lcscosta ];
+    license = licenses.gpl3;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = platforms.linux;
+    mainProgram = "en-croissant";
+  };
+}
