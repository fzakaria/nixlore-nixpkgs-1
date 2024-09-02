From: "Keto" <therealketo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ldid-procursus: Migrate to `by-name`
Date: Mon, 02 Sep 2024 02:09:30 +0000
Message-ID: <338919.patch.135d18025393@nixpkgs.nixlore.dev>
In-Reply-To: <338919@nixpkgs.nixlore.dev>
References: <338919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338919/commits/135d18025393b9a9033d28ca72fd096799220045
X-GitHub-Login: TheRealKeto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldid-procursus/package.nix    | 52 +++++++++++++++++++
 .../tools/ldid-procursus/default.nix          | 44 ----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 52 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/ld/ldid-procursus/package.nix
 delete mode 100644 pkgs/development/tools/ldid-procursus/default.nix

diff --git a/pkgs/by-name/ld/ldid-procursus/package.nix b/pkgs/by-name/ld/ldid-procursus/package.nix
new file mode 100644
index 000000000000..5f84a975dc21
--- /dev/null
+++ b/pkgs/by-name/ld/ldid-procursus/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  libplist,
+  openssl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ldid-procursus";
+  version = "2.1.5-procursus7";
+
+  src = fetchFromGitHub {
+    owner = "ProcursusTeam";
+    repo = "ldid";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-QnSmWY9zCOPYAn2VHc5H+VQXjTCyr0EuosxvKGGpDtQ=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    libplist
+    openssl
+  ];
+
+  stripDebugFlags = [ "--strip-unneeded" ];
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace "pkg-config" "$PKG_CONFIG"
+  '';
+
+  postInstall = ''
+    installShellCompletion --cmd ldid --zsh _ldid
+  '';
+
+  meta = with lib; {
+    mainProgram = "ldid";
+    description = "Put real or fake signatures in a Mach-O binary";
+    homepage = "https://github.com/ProcursusTeam/ldid";
+    maintainers = with maintainers; [ keto ];
+    platforms = platforms.unix;
+    license = licenses.agpl3Only;
+  };
+})
diff --git a/pkgs/development/tools/ldid-procursus/default.nix b/pkgs/development/tools/ldid-procursus/default.nix
deleted file mode 100644
index b9ffbb2fc871..000000000000
--- a/pkgs/development/tools/ldid-procursus/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, installShellFiles
-, pkg-config
-, libplist
-, openssl
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ldid-procursus";
-  version = "2.1.5-procursus7";
-
-  src = fetchFromGitHub {
-    owner = "ProcursusTeam";
-    repo = "ldid";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-QnSmWY9zCOPYAn2VHc5H+VQXjTCyr0EuosxvKGGpDtQ=";
-  };
-
-  nativeBuildInputs = [ pkg-config installShellFiles ];
-  buildInputs = [ libplist openssl ];
-
-  stripDebugFlags = [ "--strip-unneeded" ];
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace "pkg-config" "$PKG_CONFIG"
-  '';
-
-  postInstall = ''
-    installShellCompletion --cmd ldid --zsh _ldid
-  '';
-
-  meta = with lib; {
-    mainProgram = "ldid";
-    description = "Put real or fake signatures in a Mach-O binary";
-    homepage = "https://github.com/ProcursusTeam/ldid";
-    maintainers = with maintainers; [ keto ];
-    platforms = platforms.unix;
-    license = licenses.agpl3Only;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 030e8b34b119..029c7251e276 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39662,8 +39662,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
 
-  ldid-procursus = callPackage ../development/tools/ldid-procursus { };
-
   xcolor = callPackage ../tools/graphics/xcolor { };
 
   xcfun = callPackage ../development/libraries/science/chemistry/xcfun { };
