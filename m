From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ghostty: add wrapper for configuration file
Date: Thu, 20 Feb 2025 18:50:32 +0000
Message-ID: <383728.patch.f687b6b774e0@nixpkgs.nixlore.dev>
In-Reply-To: <383728@nixpkgs.nixlore.dev>
References: <383728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383728/commits/f687b6b774e0b3c0e7308f89f9c1a8a4bdc235af
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostty-unwrapped/package.nix | 19 +----
 pkgs/by-name/gh/ghostty/package.nix           | 77 +++++++++++++++++++
 2 files changed, 79 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/by-name/gh/ghostty/package.nix

diff --git a/pkgs/by-name/gh/ghostty-unwrapped/package.nix b/pkgs/by-name/gh/ghostty-unwrapped/package.nix
index bf8359959186..b93727b369a2 100644
--- a/pkgs/by-name/gh/ghostty-unwrapped/package.nix
+++ b/pkgs/by-name/gh/ghostty-unwrapped/package.nix
@@ -13,13 +13,10 @@
   libX11,
   libadwaita,
   ncurses,
-  nixosTests,
   oniguruma,
   pandoc,
   pkg-config,
   removeReferencesTo,
-  versionCheckHook,
-  wrapGAppsHook4,
   zig_0_13,
   # Usually you would override `zig.hook` with this, but we do that internally
   # since upstream recommends a non-default level
@@ -74,7 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals (appRuntime == "gtk") [
       glib # Required for `glib-compile-schemas`
-      wrapGAppsHook4
     ];
 
   buildInputs =
@@ -148,22 +144,11 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $vim $out/share/vim-plugins
 
 
-    remove-references-to -t ${finalAttrs.deps} $out/bin/.ghostty-wrapped
+    remove-references-to -t ${finalAttrs.deps} $out/bin/ghostty
   '';
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-
-  doInstallCheck = true;
-
-  versionCheckProgramArg = [ "--version" ];
-
   passthru = {
-    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
-      inherit (nixosTests) allTerminfo;
-      nixos = nixosTests.terminal-emulators.ghostty;
-    };
+    inherit appRuntime;
   };
 
   meta = {
diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
new file mode 100644
index 000000000000..970de2200901
--- /dev/null
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  formats,
+  ghostty-unwrapped,
+  makeBinaryWrapper,
+  nixosTests,
+  symlinkJoin,
+  versionCheckHook,
+  wrapGAppsHook4,
+  settings ? { },
+}:
+
+symlinkJoin rec {
+  inherit (ghostty-unwrapped) pname version outputs;
+
+  paths = [ ghostty-unwrapped ];
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    versionCheckHook
+  ] ++ lib.optionals (ghostty-unwrapped.appRuntime == "gtk") [ wrapGAppsHook4 ];
+
+  makeWrapperArgs = lib.optionals (settings != { }) [
+    "--add-flags"
+    "--config-file=${passthru.configurationFile}"
+  ];
+
+  versionCheckProgramArg = [ "--version" ];
+
+  postBuild =
+    ''
+      concatTo makeWrapperArgsArray makeWrapperArgs gappsWrapperArgs
+      wrapProgram $out/bin/ghostty "''${makeWrapperArgsArray[@]}"
+      versionCheckHook
+    ''
+    # Link back to the unwrapped package's split outputs
+    + lib.concatLines (
+      map (output: "ln -s ${ghostty-unwrapped.${output}} \$${output}") (
+        lib.remove "out" ghostty-unwrapped.outputs
+      )
+    );
+
+  passthru =
+    {
+      inherit ghostty-unwrapped;
+
+      configurationFileFormat = formats.keyValue {
+        listsAsDuplicateKeys = true;
+        mkKeyValue = lib.generators.mkKeyValueDefault { } " = ";
+      };
+
+      tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+        inherit (nixosTests) allTerminfo;
+        nixos = nixosTests.terminal-emulators.ghostty;
+      };
+    }
+    // lib.optionalAttrs (settings != { }) {
+      configurationFile = passthru.configurationFileFormat.generate "ghostty-config" settings;
+    };
+
+  meta = {
+    inherit (ghostty-unwrapped.meta)
+      description
+      longDescription
+      homepage
+      downloadPage
+      changelog
+      license
+      mainProgram
+      maintainers
+      outputsToInstall
+      platforms
+      broken
+      ;
+  };
+}
