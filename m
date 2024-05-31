From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-catwalk: 0.1.0 -> 1.3.1
Date: Fri, 31 May 2024 21:50:03 +0000
Message-ID: <316268.patch.9910485a9feb@nixpkgs.nixlore.dev>
In-Reply-To: <316268@nixpkgs.nixlore.dev>
References: <316268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316268/commits/9910485a9febcc21bb36b62de831bad8d6832eee
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ca/catppuccin-catwalk/package.nix | 54 +++++++++++++++++++
 .../tools/misc/catppuccin-catwalk/default.nix | 48 -----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 54 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/ca/catppuccin-catwalk/package.nix
 delete mode 100644 pkgs/development/tools/misc/catppuccin-catwalk/default.nix

diff --git a/pkgs/by-name/ca/catppuccin-catwalk/package.nix b/pkgs/by-name/ca/catppuccin-catwalk/package.nix
new file mode 100644
index 000000000000..52d5f2a55861
--- /dev/null
+++ b/pkgs/by-name/ca/catppuccin-catwalk/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+  pkg-config,
+  libwebp,
+}:
+let
+  version = "1.3.1";
+in
+rustPlatform.buildRustPackage {
+  pname = "catppuccin-catwalk";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "catppuccin";
+    repo = "toolbox";
+    rev = "refs/tags/catwalk-v${version}";
+    hash = "sha256-Mk4Kv1EfaDiqLUa+aOPeoM4jFlKoUau+VuqmnazRgGI=";
+  };
+
+  buildAndTestSubdir = "catwalk";
+  cargoHash = "sha256-qxY8CUOl7fF4afJyFjGeOVk7GX/cewC/hAaJf6m5tfA=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+  buildInputs = [ libwebp ];
+
+  postInstall = ''
+    installShellCompletion --cmd catwalk \
+      --bash <("$out/bin/catwalk" completion bash) \
+      --zsh <("$out/bin/catwalk" completion zsh) \
+      --fish <("$out/bin/catwalk" completion fish)
+  '';
+
+  doInstallCheck = !stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isElf;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    readelf -a $out/bin/catwalk | grep -F 'Shared library: [libwebp.so'
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    homepage = "https://github.com/catppuccin/toolbox/tree/main/catwalk";
+    description = "A CLI for Catppuccin that takes in four showcase images and displays them all at once";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ryanccn ];
+    mainProgram = "catwalk";
+  };
+}
diff --git a/pkgs/development/tools/misc/catppuccin-catwalk/default.nix b/pkgs/development/tools/misc/catppuccin-catwalk/default.nix
deleted file mode 100644
index 848ead3d7ed4..000000000000
--- a/pkgs/development/tools/misc/catppuccin-catwalk/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, rustPlatform
-, installShellFiles
-, pkg-config
-, libwebp
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "catppuccin-catwalk";
-  version = "0.1.0";
-
-  src = fetchFromGitHub {
-    owner = "catppuccin";
-    repo = "toolbox";
-    rev = "b38153e94622bab574224bb24a6ae953b3a849da";
-    hash = "sha256-zZRl6Xem41pBQmEoK24YR4TKiQ84nU5phBih2TF8G8g=";
-  };
-
-  buildAndTestSubdir = "catwalk";
-  cargoHash = "sha256-KoxivYLzJEjWbxIkizrMpmVwUF7bfVxl13H774lzQRg=";
-
-  nativeBuildInputs = [ installShellFiles pkg-config ];
-  buildInputs = [ libwebp ];
-
-  postInstall = ''
-    installShellCompletion --cmd catwalk \
-      --bash <("$out/bin/catwalk" completion bash) \
-      --zsh <("$out/bin/catwalk" completion zsh) \
-      --fish <("$out/bin/catwalk" completion fish)
-  '';
-
-  doInstallCheck = !stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isElf;
-  installCheckPhase = ''
-    runHook preInstallCheck
-    readelf -a $out/bin/catwalk | grep -F 'Shared library: [libwebp.so'
-    runHook postInstallCheck
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/catppuccin/toolbox/tree/main/catwalk";
-    description = "A CLI for Catppuccin that takes in four showcase images and displays them all at once";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ryanccn ];
-    mainProgram = "catwalk";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79dca219819a..fb16233f8ab5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -419,8 +419,6 @@ with pkgs;
 
   catatonit = callPackage ../applications/virtualization/catatonit { };
 
-  catppuccin-catwalk = callPackage ../development/tools/misc/catppuccin-catwalk { };
-
   catppuccin-gtk = callPackage ../data/themes/catppuccin-gtk { };
 
   catppuccin-kde = callPackage ../data/themes/catppuccin-kde { };
