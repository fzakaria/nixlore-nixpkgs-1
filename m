From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gimpPlugins.bimp
Date: Sun, 29 Dec 2024 20:59:28 +0000
Message-ID: <369212.c2564836940@nixpkgs.nixlore.dev>
In-Reply-To: <369212@nixpkgs.nixlore.dev>
References: <369212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369212#issuecomment-2564836940
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream issue: https://github.com/alessandrofrancesconi/gimp-plugin-bimp/issues/411

a couple of ways to fix the build:

void casts
```diff
diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index bf30838cc12b..aa20f129019e 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -115,16 +115,14 @@ lib.makeScope pkgs.newScope (
       postPatch = ''
         substituteInPlace Makefile \
           --replace-fail "gcc" "${stdenv.cc.targetPrefix}cc"
+
+        # https://github.com/alessandrofrancesconi/gimp-plugin-bimp/issues/411
+        substituteInPlace src/bimp-manipulations-gui.c \
+          --replace-fail "save = &" "save = (void (*)(void*))"
       '';
 
       nativeBuildInputs = with pkgs; [ which ];
 
-      env.NIX_CFLAGS_COMPILE = toString (
-        lib.optionals stdenv.cc.isClang [
-          "-Wno-error=incompatible-function-pointer-types"
-        ]
-      );
-
       installFlags = [
         "SYSTEM_INSTALL_DIR=${placeholder "out"}/${gimp.targetPluginDir}/bimp"
       ];

```
or

disable error
```diff
diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index bf30838cc12b..f1cbac4d0242 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -119,11 +119,7 @@ lib.makeScope pkgs.newScope (
 
       nativeBuildInputs = with pkgs; [ which ];
 
-      env.NIX_CFLAGS_COMPILE = toString (
-        lib.optionals stdenv.cc.isClang [
-          "-Wno-error=incompatible-function-pointer-types"
-        ]
-      );
+      env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
 
       installFlags = [
         "SYSTEM_INSTALL_DIR=${placeholder "out"}/${gimp.targetPluginDir}/bimp"

```
feel free to open a PR
