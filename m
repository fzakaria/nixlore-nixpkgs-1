From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] oh-my-fish: migrate to by-name
Date: Thu, 23 Nov 2023 20:21:08 +0000
Message-ID: <269493.patch.2c2ee2e2bab5@nixpkgs.nixlore.dev>
In-Reply-To: <269493@nixpkgs.nixlore.dev>
References: <269493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269493/commits/2c2ee2e2bab5cd6c38d5f8519ee3d4312ad39d0d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-fish/omf-install  |  6 +++
 pkgs/by-name/oh/oh-my-fish/package.nix  | 62 +++++++++++++++++++++++++
 pkgs/shells/fish/oh-my-fish/default.nix | 62 -------------------------
 pkgs/shells/fish/oh-my-fish/omf-install |  6 ---
 pkgs/top-level/all-packages.nix         |  4 --
 5 files changed, 68 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/oh/oh-my-fish/omf-install
 create mode 100644 pkgs/by-name/oh/oh-my-fish/package.nix
 delete mode 100644 pkgs/shells/fish/oh-my-fish/default.nix
 delete mode 100644 pkgs/shells/fish/oh-my-fish/omf-install

diff --git a/pkgs/by-name/oh/oh-my-fish/omf-install b/pkgs/by-name/oh/oh-my-fish/omf-install
new file mode 100644
index 000000000000..0b8be218e38a
--- /dev/null
+++ b/pkgs/by-name/oh/oh-my-fish/omf-install
@@ -0,0 +1,6 @@
+#!@runtimeShell@
+
+@fish@/bin/fish \
+    @OMF@/share/oh-my-fish/bin/install \
+    --noninteractive \
+    --offline=@OMF@/share/oh-my-fish
diff --git a/pkgs/by-name/oh/oh-my-fish/package.nix b/pkgs/by-name/oh/oh-my-fish/package.nix
new file mode 100644
index 000000000000..0801eb628347
--- /dev/null
+++ b/pkgs/by-name/oh/oh-my-fish/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fish
+, runtimeShell
+, substituteAll
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "oh-my-fish";
+  version = "unstable-2022-03-27";
+
+  src = fetchFromGitHub {
+    owner = "oh-my-fish";
+    repo = "oh-my-fish";
+    rev = "d428b723c8c18fef3b2a00b8b8b731177f483ad8";
+    hash = "sha256-msItKEPe7uSUpDAfCfdYZjt5NyfM3KtOrLUTO9NGqlg=";
+  };
+
+  buildInputs = [
+    fish
+  ];
+
+  strictDeps = true;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -pv $out/bin $out/share/oh-my-fish
+    cp -vr * $out/share/oh-my-fish
+
+    cp -v ${substituteAll {
+      name = "omf-install";
+      src = ./omf-install;
+      OMF = placeholder "out";
+      inherit fish runtimeShell;
+    }} $out/bin/omf-install
+
+    chmod +x $out/bin/omf-install
+    cat $out/bin/omf-install
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/oh-my-fish/oh-my-fish";
+    description = "The Fish Shell Framework";
+    longDescription = ''
+      Oh My Fish provides core infrastructure to allow you to install packages
+      which extend or modify the look of your shell. It's fast, extensible and
+      easy to use.
+    '';
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    mainProgram = "omf-install";
+    inherit (fish.meta) platforms;
+  };
+})
+# TODO: customize the omf-install script
diff --git a/pkgs/shells/fish/oh-my-fish/default.nix b/pkgs/shells/fish/oh-my-fish/default.nix
deleted file mode 100644
index 0801eb628347..000000000000
--- a/pkgs/shells/fish/oh-my-fish/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fish
-, runtimeShell
-, substituteAll
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "oh-my-fish";
-  version = "unstable-2022-03-27";
-
-  src = fetchFromGitHub {
-    owner = "oh-my-fish";
-    repo = "oh-my-fish";
-    rev = "d428b723c8c18fef3b2a00b8b8b731177f483ad8";
-    hash = "sha256-msItKEPe7uSUpDAfCfdYZjt5NyfM3KtOrLUTO9NGqlg=";
-  };
-
-  buildInputs = [
-    fish
-  ];
-
-  strictDeps = true;
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -pv $out/bin $out/share/oh-my-fish
-    cp -vr * $out/share/oh-my-fish
-
-    cp -v ${substituteAll {
-      name = "omf-install";
-      src = ./omf-install;
-      OMF = placeholder "out";
-      inherit fish runtimeShell;
-    }} $out/bin/omf-install
-
-    chmod +x $out/bin/omf-install
-    cat $out/bin/omf-install
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/oh-my-fish/oh-my-fish";
-    description = "The Fish Shell Framework";
-    longDescription = ''
-      Oh My Fish provides core infrastructure to allow you to install packages
-      which extend or modify the look of your shell. It's fast, extensible and
-      easy to use.
-    '';
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    mainProgram = "omf-install";
-    inherit (fish.meta) platforms;
-  };
-})
-# TODO: customize the omf-install script
diff --git a/pkgs/shells/fish/oh-my-fish/omf-install b/pkgs/shells/fish/oh-my-fish/omf-install
deleted file mode 100644
index 0b8be218e38a..000000000000
--- a/pkgs/shells/fish/oh-my-fish/omf-install
+++ /dev/null
@@ -1,6 +0,0 @@
-#!@runtimeShell@
-
-@fish@/bin/fish \
-    @OMF@/share/oh-my-fish/bin/install \
-    --noninteractive \
-    --offline=@OMF@/share/oh-my-fish
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11769b120333..1c21a3b79da3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11539,8 +11539,6 @@ with pkgs;
 
   oh-my-posh = callPackage ../development/tools/oh-my-posh { };
 
-  oh-my-zsh = callPackage ../shells/zsh/oh-my-zsh { };
-
   ola = callPackage ../applications/misc/ola {
     protobuf = protobuf_21;
   };
@@ -15410,8 +15408,6 @@ with pkgs;
 
   fish = callPackage ../shells/fish { };
 
-  oh-my-fish = callPackage ../shells/fish/oh-my-fish { };
-
   wrapFish = callPackage ../shells/fish/wrapper.nix { };
 
   fishPlugins = recurseIntoAttrs (callPackage ../shells/fish/plugins { });
