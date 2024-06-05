From: "znaniye" <zn4niye@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ols: refactor
Date: Wed, 05 Jun 2024 13:12:39 +0000
Message-ID: <317452.patch.ee54d80c9bb7@nixpkgs.nixlore.dev>
In-Reply-To: <317452@nixpkgs.nixlore.dev>
References: <317452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317452/commits/ee54d80c9bb7fdd15cb8f2684a44f0b2ec7095c6
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ols/package.nix        | 59 ++++++++++++++++++++++++++
 pkgs/development/tools/ols/default.nix | 55 ------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 59 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/ol/ols/package.nix
 delete mode 100644 pkgs/development/tools/ols/default.nix

diff --git a/pkgs/by-name/ol/ols/package.nix b/pkgs/by-name/ol/ols/package.nix
new file mode 100644
index 000000000000..86d9db36c06c
--- /dev/null
+++ b/pkgs/by-name/ol/ols/package.nix
@@ -0,0 +1,59 @@
+{
+  fetchFromGitHub,
+  lib,
+  makeBinaryWrapper,
+  odin,
+  stdenv,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "ols";
+  version = "0-unstable-2024-06-04";
+
+  src = fetchFromGitHub {
+    owner = "DanielGavin";
+    repo = "ols";
+    rev = "5805fd0b688446eeb23528497972b9f934208f1a";
+    hash = "sha256-zvojGIxMGawddWx5vnBQMTybz+jL9LXfaShbof7wwq0=";
+  };
+
+  postPatch = ''
+    patchShebangs build.sh
+  '';
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  buildInputs = [ odin ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    ./build.sh
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ols -t $out/bin/
+    wrapProgram $out/bin/ols --set-default ODIN_ROOT ${odin}/share
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    inherit (odin.meta) platforms;
+    description = "Language server for the Odin programming language";
+    homepage = "https://github.com/DanielGavin/ols";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      astavie
+      znaniye
+    ];
+    mainProgram = "ols";
+  };
+}
diff --git a/pkgs/development/tools/ols/default.nix b/pkgs/development/tools/ols/default.nix
deleted file mode 100644
index af950773c06d..000000000000
--- a/pkgs/development/tools/ols/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ stdenv, fetchFromGitHub, makeBinaryWrapper, unstableGitUpdater, odin, lib }:
-
-stdenv.mkDerivation {
-  pname = "ols";
-  version = "0-unstable-2024-06-04";
-
-  src = fetchFromGitHub {
-    owner = "DanielGavin";
-    repo = "ols";
-    rev = "5805fd0b688446eeb23528497972b9f934208f1a";
-    hash = "sha256-zvojGIxMGawddWx5vnBQMTybz+jL9LXfaShbof7wwq0=";
-  };
-
-  passthru.updateScript = unstableGitUpdater {
-    hardcodeZeroVersion = true;
-  };
-
-  nativeBuildInputs = [
-    makeBinaryWrapper
-  ];
-
-  buildInputs = [
-    odin
-  ];
-
-  postPatch = ''
-    patchShebangs build.sh
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    ./build.sh
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 ols -t $out/bin/
-    wrapProgram $out/bin/ols --set-default ODIN_ROOT ${odin}/share
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    inherit (odin.meta) platforms;
-    description = "Language server for the Odin programming language";
-    mainProgram = "ols";
-    homepage = "https://github.com/DanielGavin/ols";
-    license = licenses.mit;
-    maintainers = with maintainers; [ astavie znaniye ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 888cbbbb9b01..11497d10f1e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27651,8 +27651,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  ols = callPackage ../development/tools/ols { };
-
   openpam = callPackage ../development/libraries/openpam { };
 
   openbsm = callPackage ../development/libraries/openbsm { };
