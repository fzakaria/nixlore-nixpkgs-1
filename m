From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] alice-lg: migrate to by-name
Date: Sun, 20 Oct 2024 14:42:08 +0000
Message-ID: <350031.patch.d8ca7f6f4aa9@nixpkgs.nixlore.dev>
In-Reply-To: <350031@nixpkgs.nixlore.dev>
References: <350031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350031/commits/d8ca7f6f4aa94d282f36a601e9188121434733e1
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alice-lg/package.nix | 93 ++++++++++++++++++++++++++++
 pkgs/servers/alice-lg/default.nix    | 93 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 93 insertions(+), 95 deletions(-)
 create mode 100644 pkgs/by-name/al/alice-lg/package.nix
 delete mode 100644 pkgs/servers/alice-lg/default.nix

diff --git a/pkgs/by-name/al/alice-lg/package.nix b/pkgs/by-name/al/alice-lg/package.nix
new file mode 100644
index 000000000000..da96bcc87b30
--- /dev/null
+++ b/pkgs/by-name/al/alice-lg/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  fetchYarnDeps,
+  stdenv,
+  yarn,
+  nodejs,
+  nixosTests,
+  fixup-yarn-lock,
+}:
+
+buildGoModule rec {
+  pname = "alice-lg";
+  version = "6.1.0";
+
+  src = fetchFromGitHub {
+    owner = "alice-lg";
+    repo = "alice-lg";
+    rev = version;
+    hash = "sha256-BbwTLHDtpa8HCECIiy+UxyQiLf9iAD2GzE0azXk7QGU=";
+  };
+
+  vendorHash = "sha256-8N5E1CW5Z7HujwXRsZLv7y4uNOJkjj155kmX9PCjajQ=";
+
+  passthru.ui = stdenv.mkDerivation {
+    pname = "alice-lg-ui";
+    src = "${src}/ui";
+    inherit version;
+
+    yarnOfflineCache = fetchYarnDeps {
+      yarnLock = src + "/ui/yarn.lock";
+      hash = "sha256-PwByNIegKYTOT8Yg3nDMDFZiLRVkbX07z99YaDiBsIY=";
+    };
+
+    nativeBuildInputs = [
+      nodejs
+      yarn
+      fixup-yarn-lock
+    ];
+
+    configurePhase = ''
+      runHook preConfigure
+
+      # Yarn and bundler wants a real home directory to write cache, config, etc to
+      export HOME=$NIX_BUILD_TOP/fake_home
+
+      # Make yarn install packages from our offline cache, not the registry
+      yarn config --offline set yarn-offline-mirror $yarnOfflineCache
+
+      # Fixup "resolved"-entries in yarn.lock to match our offline cache
+      fixup-yarn-lock yarn.lock
+
+      yarn install --offline --frozen-lockfile --ignore-scripts --no-progress --non-interactive
+      patchShebangs node_modules/
+      runHook postConfigure
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+
+      ./node_modules/.bin/react-scripts build
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mv build $out
+
+      runHook postInstall
+    '';
+  };
+
+  preBuild = ''
+    cp -R ${passthru.ui}/ ui/build/
+  '';
+
+  subPackages = [ "cmd/alice-lg" ];
+  doCheck = false;
+
+  passthru.tests = nixosTests.alice-lg;
+
+  meta = {
+    homepage = "https://github.com/alice-lg/alice-lg";
+    description = "Looking-glass for BGP sessions";
+    changelog = "https://github.com/alice-lg/alice-lg/blob/main/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ stv0g ];
+    mainProgram = "alice-lg";
+  };
+}
diff --git a/pkgs/servers/alice-lg/default.nix b/pkgs/servers/alice-lg/default.nix
deleted file mode 100644
index da96bcc87b30..000000000000
--- a/pkgs/servers/alice-lg/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-  fetchYarnDeps,
-  stdenv,
-  yarn,
-  nodejs,
-  nixosTests,
-  fixup-yarn-lock,
-}:
-
-buildGoModule rec {
-  pname = "alice-lg";
-  version = "6.1.0";
-
-  src = fetchFromGitHub {
-    owner = "alice-lg";
-    repo = "alice-lg";
-    rev = version;
-    hash = "sha256-BbwTLHDtpa8HCECIiy+UxyQiLf9iAD2GzE0azXk7QGU=";
-  };
-
-  vendorHash = "sha256-8N5E1CW5Z7HujwXRsZLv7y4uNOJkjj155kmX9PCjajQ=";
-
-  passthru.ui = stdenv.mkDerivation {
-    pname = "alice-lg-ui";
-    src = "${src}/ui";
-    inherit version;
-
-    yarnOfflineCache = fetchYarnDeps {
-      yarnLock = src + "/ui/yarn.lock";
-      hash = "sha256-PwByNIegKYTOT8Yg3nDMDFZiLRVkbX07z99YaDiBsIY=";
-    };
-
-    nativeBuildInputs = [
-      nodejs
-      yarn
-      fixup-yarn-lock
-    ];
-
-    configurePhase = ''
-      runHook preConfigure
-
-      # Yarn and bundler wants a real home directory to write cache, config, etc to
-      export HOME=$NIX_BUILD_TOP/fake_home
-
-      # Make yarn install packages from our offline cache, not the registry
-      yarn config --offline set yarn-offline-mirror $yarnOfflineCache
-
-      # Fixup "resolved"-entries in yarn.lock to match our offline cache
-      fixup-yarn-lock yarn.lock
-
-      yarn install --offline --frozen-lockfile --ignore-scripts --no-progress --non-interactive
-      patchShebangs node_modules/
-      runHook postConfigure
-    '';
-
-    buildPhase = ''
-      runHook preBuild
-
-      ./node_modules/.bin/react-scripts build
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mv build $out
-
-      runHook postInstall
-    '';
-  };
-
-  preBuild = ''
-    cp -R ${passthru.ui}/ ui/build/
-  '';
-
-  subPackages = [ "cmd/alice-lg" ];
-  doCheck = false;
-
-  passthru.tests = nixosTests.alice-lg;
-
-  meta = {
-    homepage = "https://github.com/alice-lg/alice-lg";
-    description = "Looking-glass for BGP sessions";
-    changelog = "https://github.com/alice-lg/alice-lg/blob/main/CHANGELOG.md";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ stv0g ];
-    mainProgram = "alice-lg";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bda58a57c3ec..a05e092a2662 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1603,8 +1603,6 @@ with pkgs;
   inherit (recurseIntoAttrs (callPackage ../tools/package-management/akku { }))
     akku akkuPackages;
 
-  alice-lg = callPackage ../servers/alice-lg{ };
-
   alice-tools = callPackage ../tools/games/alice-tools {
     withGUI = false;
   };
