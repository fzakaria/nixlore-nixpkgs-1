From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] acpica-tools: Move package definition into by-name directory
Date: Sat, 31 Aug 2024 19:33:59 +0000
Message-ID: <338672.patch.4ce2599a98ee@nixpkgs.nixlore.dev>
In-Reply-To: <338672@nixpkgs.nixlore.dev>
References: <338672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338672/commits/4ce2599a98eeacf582b7c055c3101a4537e03d4c
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ac/acpica-tools/package.nix   | 56 ++++++++++++++++++++++
 pkgs/tools/system/acpica-tools/default.nix | 56 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 56 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/ac/acpica-tools/package.nix
 delete mode 100644 pkgs/tools/system/acpica-tools/default.nix

diff --git a/pkgs/by-name/ac/acpica-tools/package.nix b/pkgs/by-name/ac/acpica-tools/package.nix
new file mode 100644
index 000000000000..a6df3468cd8c
--- /dev/null
+++ b/pkgs/by-name/ac/acpica-tools/package.nix
@@ -0,0 +1,56 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, bison
+, flex
+}:
+
+stdenv.mkDerivation rec {
+  pname = "acpica-tools";
+  version = "20240827";
+
+  src = fetchFromGitHub {
+    owner = "acpica";
+    repo = "acpica";
+    rev = "refs/tags/version-${version}";
+    hash = "sha256-RlhKBvydesUdBaFUHk3sSM6SRIZ7q5IqnibX+hps+Tc=";
+  };
+
+  nativeBuildInputs = [ bison flex ];
+
+  buildFlags = [
+    "acpibin"
+    "acpidump"
+    "acpiexamples"
+    "acpiexec"
+    "acpihelp"
+    "acpisrc"
+    "acpixtract"
+    "iasl"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString ([
+    "-O3"
+  ]);
+
+  enableParallelBuilding = true;
+
+  # i686 builds fail with hardening enabled (due to -Wformat-overflow). Disable
+  # -Werror altogether to make this derivation less fragile to toolchain
+  # updates.
+  NOWERROR = "TRUE";
+
+  # We can handle stripping ourselves.
+  # Unless we are on Darwin. Upstream makefiles degrade coreutils install to cp if _APPLE is detected.
+  INSTALLFLAGS = lib.optionals (!stdenv.isDarwin) "-m 555";
+
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = with lib; {
+    homepage = "https://www.acpica.org/";
+    description = "ACPICA Tools";
+    license = with licenses; [ iasl gpl2Only bsd3 ];
+    maintainers = with maintainers; [ tadfisher ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/tools/system/acpica-tools/default.nix b/pkgs/tools/system/acpica-tools/default.nix
deleted file mode 100644
index a6df3468cd8c..000000000000
--- a/pkgs/tools/system/acpica-tools/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, bison
-, flex
-}:
-
-stdenv.mkDerivation rec {
-  pname = "acpica-tools";
-  version = "20240827";
-
-  src = fetchFromGitHub {
-    owner = "acpica";
-    repo = "acpica";
-    rev = "refs/tags/version-${version}";
-    hash = "sha256-RlhKBvydesUdBaFUHk3sSM6SRIZ7q5IqnibX+hps+Tc=";
-  };
-
-  nativeBuildInputs = [ bison flex ];
-
-  buildFlags = [
-    "acpibin"
-    "acpidump"
-    "acpiexamples"
-    "acpiexec"
-    "acpihelp"
-    "acpisrc"
-    "acpixtract"
-    "iasl"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString ([
-    "-O3"
-  ]);
-
-  enableParallelBuilding = true;
-
-  # i686 builds fail with hardening enabled (due to -Wformat-overflow). Disable
-  # -Werror altogether to make this derivation less fragile to toolchain
-  # updates.
-  NOWERROR = "TRUE";
-
-  # We can handle stripping ourselves.
-  # Unless we are on Darwin. Upstream makefiles degrade coreutils install to cp if _APPLE is detected.
-  INSTALLFLAGS = lib.optionals (!stdenv.isDarwin) "-m 555";
-
-  installFlags = [ "PREFIX=${placeholder "out"}" ];
-
-  meta = with lib; {
-    homepage = "https://www.acpica.org/";
-    description = "ACPICA Tools";
-    license = with licenses; [ iasl gpl2Only bsd3 ];
-    maintainers = with maintainers; [ tadfisher ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b005d902b096..1352af0af5c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1484,8 +1484,6 @@ with pkgs;
 
   alsaequal = callPackage ../tools/audio/alsaequal { };
 
-  acpica-tools = callPackage ../tools/system/acpica-tools { };
-
   amdgpu_top = callPackage ../tools/system/amdgpu_top { };
 
   acquire = with python3Packages; toPythonApplication acquire;
