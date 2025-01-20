From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lpac: init at 2.2.1
Date: Mon, 20 Jan 2025 19:43:44 +0000
Message-ID: <375370.patch.a2247e78d5dd@nixpkgs.nixlore.dev>
In-Reply-To: <375370@nixpkgs.nixlore.dev>
References: <375370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375370/commits/a2247e78d5dda1ac0f1f5840d58f84b26395e84f
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Lin Yinfeng <lin.yinfeng@outlook.com>
---
 pkgs/by-name/lp/lpac/lpac-version.patch | 13 ++++++
 pkgs/by-name/lp/lpac/package.nix        | 59 +++++++++++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/lp/lpac/lpac-version.patch
 create mode 100644 pkgs/by-name/lp/lpac/package.nix

diff --git a/pkgs/by-name/lp/lpac/lpac-version.patch b/pkgs/by-name/lp/lpac/lpac-version.patch
new file mode 100644
index 000000000000..880bffdde934
--- /dev/null
+++ b/pkgs/by-name/lp/lpac/lpac-version.patch
@@ -0,0 +1,13 @@
+diff --git a/cmake/git-version.cmake b/cmake/git-version.cmake
+index be226fd..1451ff6 100644
+--- a/cmake/git-version.cmake
++++ b/cmake/git-version.cmake
+@@ -15,6 +15,8 @@ if(GIT_EXECUTABLE)
+   endif()
+ endif()
+ 
++set(LPAC_VERSION "$ENV{LPAC_VERSION}")
++
+ # Final fallback: Just use a bogus version string that is semantically older
+ # than anything else and spit out a warning to the developer.
+ if(NOT DEFINED LPAC_VERSION)
diff --git a/pkgs/by-name/lp/lpac/package.nix b/pkgs/by-name/lp/lpac/package.nix
new file mode 100644
index 000000000000..630ba90a31ab
--- /dev/null
+++ b/pkgs/by-name/lp/lpac/package.nix
@@ -0,0 +1,59 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  cmake,
+  pkg-config,
+  pcsclite,
+  curl,
+  withDrivers ? true,
+  withLibeuicc ? true,
+  nix-update-script,
+}:
+
+let
+  inherit (lib) optional;
+in
+stdenv.mkDerivation (finalAttrs: {
+
+  pname = "lpac";
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "estkme-group";
+    repo = "lpac";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dxoYuX3dNj4piXQBqU4w1ICeyOGid35c+6ZITQiN6wA=";
+  };
+
+  env.LPAC_VERSION = finalAttrs.version;
+
+  patches = [ ./lpac-version.patch ];
+
+  cmakeFlags =
+    optional withDrivers "-DLPAC_DYNAMIC_DRIVERS=on"
+    ++ optional withLibeuicc "-DLPAC_DYNAMIC_LIBEUICC=on";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    curl
+    pcsclite
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { attrPath = finalAttrs.pname; };
+  };
+
+  meta = {
+    description = "C-based eUICC LPA";
+    homepage = "https://github.com/estkme-group/lpac";
+    mainProgram = "lpac";
+    license = [ lib.licenses.agpl3Plus ] ++ optional withLibeuicc lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ sarcasticadmin ];
+    platforms = lib.platforms.all;
+  };
+})
