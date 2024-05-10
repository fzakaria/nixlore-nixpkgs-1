From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rmfakecloud: migrate to by-name
Date: Fri, 10 May 2024 12:33:01 +0000
Message-ID: <310571.patch.0b1f0db71793@nixpkgs.nixlore.dev>
In-Reply-To: <310571@nixpkgs.nixlore.dev>
References: <310571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310571/commits/0b1f0db71793e91b5adaa5a5ad302138d7d7804e
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmfakecloud/package.nix | 36 ++++++++++++++++++++++++
 pkgs/by-name/rm/rmfakecloud/webui.nix   | 37 +++++++++++++++++++++++++
 pkgs/servers/rmfakecloud/default.nix    | 36 ------------------------
 pkgs/servers/rmfakecloud/webui.nix      | 37 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 5 files changed, 73 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/rm/rmfakecloud/package.nix
 create mode 100644 pkgs/by-name/rm/rmfakecloud/webui.nix
 delete mode 100644 pkgs/servers/rmfakecloud/default.nix
 delete mode 100644 pkgs/servers/rmfakecloud/webui.nix

diff --git a/pkgs/by-name/rm/rmfakecloud/package.nix b/pkgs/by-name/rm/rmfakecloud/package.nix
new file mode 100644
index 000000000000..44d7b02d721d
--- /dev/null
+++ b/pkgs/by-name/rm/rmfakecloud/package.nix
@@ -0,0 +1,36 @@
+{ lib, fetchFromGitHub, buildGoModule, callPackage, enableWebui ? true }:
+
+buildGoModule rec {
+  pname = "rmfakecloud";
+  version = "0.0.18";
+
+  src = fetchFromGitHub {
+    owner = "ddvk";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-J8oB5C5FYZTVq9zopHoL6WYpfTyiiyrQ4YSGu+2eaKw=";
+  };
+
+  vendorHash = "sha256-S43qNDAlDWhrkfSffCooveemR1Z7KXS18t97UoolgBM=";
+
+  ui = callPackage ./webui.nix { inherit version src; };
+
+  postPatch = if enableWebui then ''
+    mkdir -p ui/build
+    cp -r ${ui}/* ui/build
+  '' else ''
+    sed -i '/go:/d' ui/assets.go
+  '';
+
+  ldflags = [
+    "-s" "-w" "-X main.version=v${version}"
+  ];
+
+  meta = with lib; {
+    description = "Host your own cloud for the Remarkable";
+    homepage = "https://ddvk.github.io/rmfakecloud/";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ pacien martinetd ];
+    mainProgram = "rmfakecloud";
+  };
+}
diff --git a/pkgs/by-name/rm/rmfakecloud/webui.nix b/pkgs/by-name/rm/rmfakecloud/webui.nix
new file mode 100644
index 000000000000..98c4822a90b3
--- /dev/null
+++ b/pkgs/by-name/rm/rmfakecloud/webui.nix
@@ -0,0 +1,37 @@
+{ version, src, stdenv, lib, fetchYarnDeps, fixup-yarn-lock, yarn, nodejs }:
+
+stdenv.mkDerivation rec {
+  inherit version src;
+
+  pname = "rmfakecloud-webui";
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${src}/ui/yarn.lock";
+    sha256 = "sha256-JLCrpzytMKejmW+WlM6yybsoIZiimiJdPG5dSIn1L14=";
+  };
+
+  nativeBuildInputs = [ fixup-yarn-lock yarn nodejs ];
+
+  buildPhase = ''
+    export HOME=$(mktemp -d)
+    cd ui
+    fixup-yarn-lock yarn.lock
+    yarn config --offline set yarn-offline-mirror ${yarnOfflineCache}
+    yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
+    patchShebangs node_modules
+    export PATH=$PWD/node_modules/.bin:$PATH
+    ./node_modules/.bin/react-scripts build
+    mkdir -p $out
+    cd ..
+  '';
+
+  installPhase = ''
+    cp -r ui/build/* $out
+  '';
+
+  meta = with lib; {
+    description = "Only the webui files for rmfakecloud";
+    homepage = "https://ddvk.github.io/rmfakecloud/";
+    license = licenses.agpl3Only;
+  };
+}
diff --git a/pkgs/servers/rmfakecloud/default.nix b/pkgs/servers/rmfakecloud/default.nix
deleted file mode 100644
index 44d7b02d721d..000000000000
--- a/pkgs/servers/rmfakecloud/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, fetchFromGitHub, buildGoModule, callPackage, enableWebui ? true }:
-
-buildGoModule rec {
-  pname = "rmfakecloud";
-  version = "0.0.18";
-
-  src = fetchFromGitHub {
-    owner = "ddvk";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-J8oB5C5FYZTVq9zopHoL6WYpfTyiiyrQ4YSGu+2eaKw=";
-  };
-
-  vendorHash = "sha256-S43qNDAlDWhrkfSffCooveemR1Z7KXS18t97UoolgBM=";
-
-  ui = callPackage ./webui.nix { inherit version src; };
-
-  postPatch = if enableWebui then ''
-    mkdir -p ui/build
-    cp -r ${ui}/* ui/build
-  '' else ''
-    sed -i '/go:/d' ui/assets.go
-  '';
-
-  ldflags = [
-    "-s" "-w" "-X main.version=v${version}"
-  ];
-
-  meta = with lib; {
-    description = "Host your own cloud for the Remarkable";
-    homepage = "https://ddvk.github.io/rmfakecloud/";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ pacien martinetd ];
-    mainProgram = "rmfakecloud";
-  };
-}
diff --git a/pkgs/servers/rmfakecloud/webui.nix b/pkgs/servers/rmfakecloud/webui.nix
deleted file mode 100644
index 98c4822a90b3..000000000000
--- a/pkgs/servers/rmfakecloud/webui.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ version, src, stdenv, lib, fetchYarnDeps, fixup-yarn-lock, yarn, nodejs }:
-
-stdenv.mkDerivation rec {
-  inherit version src;
-
-  pname = "rmfakecloud-webui";
-
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = "${src}/ui/yarn.lock";
-    sha256 = "sha256-JLCrpzytMKejmW+WlM6yybsoIZiimiJdPG5dSIn1L14=";
-  };
-
-  nativeBuildInputs = [ fixup-yarn-lock yarn nodejs ];
-
-  buildPhase = ''
-    export HOME=$(mktemp -d)
-    cd ui
-    fixup-yarn-lock yarn.lock
-    yarn config --offline set yarn-offline-mirror ${yarnOfflineCache}
-    yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
-    patchShebangs node_modules
-    export PATH=$PWD/node_modules/.bin:$PATH
-    ./node_modules/.bin/react-scripts build
-    mkdir -p $out
-    cd ..
-  '';
-
-  installPhase = ''
-    cp -r ui/build/* $out
-  '';
-
-  meta = with lib; {
-    description = "Only the webui files for rmfakecloud";
-    homepage = "https://ddvk.github.io/rmfakecloud/";
-    license = licenses.agpl3Only;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f3dfddf3ead..60d6b8d6ee96 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39998,8 +39998,6 @@ with pkgs;
 
   roadrunner = callPackage ../servers/roadrunner { };
 
-  rmfakecloud = callPackage ../servers/rmfakecloud { };
-
   rmfuse = callPackage ../tools/filesystems/rmfuse { };
 
   rmount = callPackage ../tools/filesystems/rmount { };
