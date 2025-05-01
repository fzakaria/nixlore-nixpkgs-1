From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lauti: rename from eintopf and update to 1.0.0
Date: Thu, 01 May 2025 09:49:42 +0000
Message-ID: <403263.patch.a19c7490faa5@nixpkgs.nixlore.dev>
In-Reply-To: <403263@nixpkgs.nixlore.dev>
References: <403263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403263/commits/a19c7490faa5bdf0763409926261b93a5194f348
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eintopf/frontend.nix | 49 ------------------------
 pkgs/by-name/ei/eintopf/package.nix  | 55 ---------------------------
 pkgs/by-name/la/lauti/frontend.nix   | 53 ++++++++++++++++++++++++++
 pkgs/by-name/la/lauti/package.nix    | 56 ++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix           |  1 +
 5 files changed, 110 insertions(+), 104 deletions(-)
 delete mode 100644 pkgs/by-name/ei/eintopf/frontend.nix
 delete mode 100644 pkgs/by-name/ei/eintopf/package.nix
 create mode 100644 pkgs/by-name/la/lauti/frontend.nix
 create mode 100644 pkgs/by-name/la/lauti/package.nix

diff --git a/pkgs/by-name/ei/eintopf/frontend.nix b/pkgs/by-name/ei/eintopf/frontend.nix
deleted file mode 100644
index 08108d97081a..000000000000
--- a/pkgs/by-name/ei/eintopf/frontend.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  stdenv,
-  fetchYarnDeps,
-  src,
-  version,
-  nodejs,
-  eintopf,
-  yarnConfigHook,
-  yarnBuildHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "eintopf";
-  inherit version src;
-
-  sourceRoot = "${finalAttrs.src.name}/backstage";
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${finalAttrs.src}/backstage/yarn.lock";
-    hash = "sha256-3TPBrQxvTfmBfhAavHy8eDcZwRZMwu0dCovnE1fcuTE=";
-  };
-
-  nativeBuildInputs = [
-    yarnConfigHook
-    yarnBuildHook
-    # Needed for executing package.json scripts
-    nodejs
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    yarn --offline --production install
-
-    mkdir -p "$out"
-    cp -r . $out/
-
-    runHook postInstall
-  '';
-
-  meta = {
-    inherit (eintopf.meta)
-      homepage
-      description
-      license
-      maintainers
-      ;
-  };
-})
diff --git a/pkgs/by-name/ei/eintopf/package.nix b/pkgs/by-name/ei/eintopf/package.nix
deleted file mode 100644
index 778741640a30..000000000000
--- a/pkgs/by-name/ei/eintopf/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitea,
-  callPackage,
-  nixosTests,
-}:
-
-let
-  version = "0.14.3";
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "Klasse-Methode";
-    repo = "eintopf";
-    rev = "v${version}";
-    hash = "sha256-cWHWRxZFoArBB5PiuY6EQubKJKm3/79fwNhnABOtBrM=";
-  };
-  frontend = callPackage ./frontend.nix { inherit src version; };
-in
-
-buildGoModule rec {
-  pname = "eintopf";
-  inherit version src;
-
-  vendorHash = "sha256-ysAgyaewREI8TaMnKH+kh33QT6AN1eLhog35lv7CbVU=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-    "-X main.revision=${src.rev}"
-  ];
-
-  preConfigure = ''
-    cp -R ${frontend}/. backstage/
-  '';
-
-  preCheck = ''
-    # Disable test, requires running Docker daemon
-    rm cmd/eintopf/main_test.go
-    rm service/email/email_test.go
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) eintopf;
-  };
-
-  meta = {
-    description = "A calendar for Stuttgart, showing events, groups and places";
-    homepage = "https://codeberg.org/Klasse-Methode/eintopf";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ onny ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/la/lauti/frontend.nix b/pkgs/by-name/la/lauti/frontend.nix
new file mode 100644
index 000000000000..67b61121790d
--- /dev/null
+++ b/pkgs/by-name/la/lauti/frontend.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  fetchYarnDeps,
+  src,
+  version,
+  nodejs,
+  lauti,
+  yarnConfigHook,
+  yarnBuildHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lauti";
+  inherit version src;
+
+  sourceRoot = "${finalAttrs.src.name}/";
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-uIDBE4ewdzrtJqOjFQTAei1TpAjQMRqls7CtG1h8KnA=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    # Needed for executing package.json scripts
+    nodejs
+  ];
+
+  preBuild = ''
+    cd backstage
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    yarn --offline --production install
+
+    mkdir -p "$out"
+    cp -r . $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    inherit (lauti.meta)
+      homepage
+      description
+      license
+      maintainers
+      ;
+  };
+})
diff --git a/pkgs/by-name/la/lauti/package.nix b/pkgs/by-name/la/lauti/package.nix
new file mode 100644
index 000000000000..f53397b39b8a
--- /dev/null
+++ b/pkgs/by-name/la/lauti/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+  callPackage,
+  nixosTests,
+}:
+
+let
+  version = "1.0.0";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "Klasse-Methode";
+    repo = "lauti";
+    tag = "v${version}";
+    hash = "sha256-cO9rK7GAVRlv5x4WI/xbXNJ594QqB+KIPUteB3TifKM=";
+  };
+  frontend = callPackage ./frontend.nix { inherit src version; };
+in
+
+buildGoModule rec {
+  pname = "lauti";
+  inherit version src;
+
+  vendorHash = "sha256-ushTvIpvRLZP3q6tLN6BA4tl2Xp/UImWugm2ZgTAm8k=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+    "-X main.revision=${src.rev}"
+  ];
+
+  preConfigure = ''
+    cp -R ${frontend}/. backstage/
+  '';
+
+  preCheck = ''
+    # Disable test, requires running Docker daemon
+    rm cmd/lauti/main_test.go
+    rm service/email/email_test.go
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) lauti;
+  };
+
+  meta = {
+    description = "An open source calendar for events, groups and places";
+    homepage = "https://lauti.org";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ onny ];
+    platforms = lib.platforms.unix;
+    mainProgram = "lauti";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ebad76789d55..6485b28e75b6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -550,6 +550,7 @@ mapAliases {
   ecryptfs-helper = throw "'ecryptfs-helper' has been removed, for filesystem-level encryption, use fscrypt"; # Added 2025-04-08
   edUnstable = throw "edUnstable was removed; use ed instead"; # Added 2024-07-01
   edgedb = throw "edgedb replaced to gel because of change of upstream"; # Added 2025-02-24
+  eintopf = lauti; # Project was renamed, added 2025-05-01
   elasticsearch7Plugins = elasticsearchPlugins;
   electronplayer = throw "'electronplayer' has been removed as it had been discontinued upstream since October 2024"; # Added 2024-12-17
 
