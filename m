From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] u-config: enable tests
Date: Sun, 06 Apr 2025 18:23:08 +0000
Message-ID: <396618.patch.25e42589f63c@nixpkgs.nixlore.dev>
In-Reply-To: <396618@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618/commits/25e42589f63cb569ff8badab0a04df8f8df12827
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u-/u-config/package.nix | 124 +++++++++++++++------------
 1 file changed, 70 insertions(+), 54 deletions(-)

diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
index 999b9fb9885e..20655172a87f 100644
--- a/pkgs/by-name/u-/u-config/package.nix
+++ b/pkgs/by-name/u-/u-config/package.nix
@@ -6,57 +6,73 @@
   nix-update-script,
 }:
 
-stdenv.mkDerivation (finalAttrs:
-let
-  binary = finalAttrs.meta.mainProgram + stdenv.hostPlatform.extensions.executable;
-  cppflags = lib.mapAttrsToList (name: value: "-D${name}=\"${value}\"") {
-    # set these to empty strings as there are no central directories for
-    # pkg-config modules, header files or libraries
-    PKG_CONFIG_PREFIX = "";
-    PKG_CONFIG_LIBDIR = "";
-    PKG_CONFIG_SYSTEM_INCLUDE_PATH = "";
-    PKG_CONFIG_SYSTEM_LIBRARY_PATH = "";
-  };
-in {
-  pname = "u-config";
-  version = "0.33.3";
-
-  src = fetchFromGitHub {
-    owner = "skeeto";
-    repo = "u-config";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-2chZwS8aC7mbPJwsf5tju2ZNZNda650qT+ARjNJ2k2g=";
-  };
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  dontConfigure = true;
-
-  # build without using Makefile as recommended by upstream
-  buildPhase = ''
-    runHook preBuild
-
-    $CC -o ${binary} ${lib.escapeShellArgs cppflags} generic_main.c
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    installBin ${binary}
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Smaller, simpler, portable pkg-config clone";
-    homepage = "https://github.com/skeeto/u-config";
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ sigmanificient ];
-    platforms = lib.platforms.all;
-    mainProgram = "pkg-config";
-  };
-})
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    inherit (lib) escapeShellArgs;
+
+    exe = stdenv.hostPlatform.extensions.executable;
+    binary = finalAttrs.meta.mainProgram + exe;
+    cppflags = lib.mapAttrsToList (name: value: "-D${name}=\"${value}\"") {
+      # set these to empty strings as there are no central directories for
+      # pkg-config modules, header files or libraries
+      PKG_CONFIG_PREFIX = "";
+      PKG_CONFIG_LIBDIR = "";
+      PKG_CONFIG_SYSTEM_INCLUDE_PATH = "";
+      PKG_CONFIG_SYSTEM_LIBRARY_PATH = "";
+    };
+  in
+  {
+    pname = "u-config";
+    version = "0.33.3";
+
+    src = fetchFromGitHub {
+      owner = "skeeto";
+      repo = "u-config";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-2chZwS8aC7mbPJwsf5tju2ZNZNda650qT+ARjNJ2k2g=";
+    };
+
+    nativeBuildInputs = [ installShellFiles ];
+
+    dontConfigure = true;
+    doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+    # build without using Makefile as recommended by upstream
+    buildPhase = ''
+      runHook preBuild
+
+      $CC -o ${binary} ${escapeShellArgs cppflags} generic_main.c
+
+      runHook postBuild
+    '';
+
+    checkPhase = ''
+      runHook preCheck
+
+      $CC -o tests${exe} ${escapeShellArgs cppflags} test_main.c
+      ./tests${exe}
+
+      runHook postCheck
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      installBin ${binary}
+
+      runHook postInstall
+    '';
+
+    passthru.updateScript = nix-update-script { };
+
+    meta = {
+      description = "Smaller, simpler, portable pkg-config clone";
+      homepage = "https://github.com/skeeto/u-config";
+      license = lib.licenses.unlicense;
+      maintainers = with lib.maintainers; [ sigmanificient ];
+      platforms = lib.platforms.all;
+      mainProgram = "pkg-config";
+    };
+  }
+)
