From: "nonetrix" <nonetrix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yazi: add desktop file
Date: Fri, 01 Mar 2024 23:16:42 +0000
Message-ID: <292684.patch.6e95a638d99f@nixpkgs.nixlore.dev>
In-Reply-To: <292684@nixpkgs.nixlore.dev>
References: <292684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292684/commits/6e95a638d99f4a72755b552de698e9422fc7accd
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi-unwrapped/package.nix | 11 ++++++++++-
 pkgs/by-name/ya/yazi/package.nix           | 11 ++++++++++-
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
index 4c2d1065fad6..1c5983e978c2 100644
--- a/pkgs/by-name/ya/yazi-unwrapped/package.nix
+++ b/pkgs/by-name/ya/yazi-unwrapped/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage rec {
 
   env.YAZI_GEN_COMPLETIONS = true;
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [ installShellFiles imagemagick ];
   buildInputs = lib.optionals stdenv.isDarwin [ Foundation ];
 
   postInstall = ''
@@ -32,6 +32,15 @@ rustPlatform.buildRustPackage rec {
       --bash ./yazi-config/completions/yazi.bash \
       --fish ./yazi-config/completions/yazi.fish \
       --zsh  ./yazi-config/completions/_yazi
+
+    # Resize logo
+    for RES in 16 24 32 48 64 128 256; do
+      mkdir -p $out/share/icons/hicolor/"$RES"x"$RES"/apps
+      convert assets/logo.png -resize "$RES"x"$RES" $out/share/icons/hicolor/"$RES"x"$RES"/apps/yazi.png
+    done
+
+    mkdir -p $out/share/applications
+    install -m644 assets/yazi.desktop $out/share/applications/
   '';
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
index 134db023edd9..7ba9869a18a2 100644
--- a/pkgs/by-name/ya/yazi/package.nix
+++ b/pkgs/by-name/ya/yazi/package.nix
@@ -39,10 +39,19 @@ runCommand yazi-unwrapped.name
 {
   inherit (yazi-unwrapped) pname version meta;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper imagemagick ];
 } ''
   mkdir -p $out/bin
   ln -s ${yazi-unwrapped}/share $out/share
   makeWrapper ${yazi-unwrapped}/bin/yazi $out/bin/yazi \
     --prefix PATH : "${lib.makeBinPath runtimePaths}"
+
+  # Resize logo
+  for RES in 16 24 32 48 64 128 256; do
+    mkdir -p $out/share/icons/hicolor/"$RES"x"$RES"/apps
+    convert assets/logo.png -resize "$RES"x"$RES" $out/share/icons/hicolor/"$RES"x"$RES"/apps/yazi.png
+  done
+
+  mkdir -p $out/share/applications
+  install -m644 assets/yazi.desktop $out/share/applications/
 ''
