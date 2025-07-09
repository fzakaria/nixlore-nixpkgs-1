From: "Nathan Warner" <nathan@frcv.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Update asdf to version 0.18.0
Date: Wed, 09 Jul 2025 17:53:52 +0000
Message-ID: <423851.patch.4f762cffaa2c@nixpkgs.nixlore.dev>
In-Reply-To: <423851@nixpkgs.nixlore.dev>
References: <423851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423851/commits/4f762cffaa2c764baa6b6daa2854b885881a4d0c
X-GitHub-Login: itsamenathan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asdf-vm/package.nix | 97 ++++++++++-------------------
 1 file changed, 33 insertions(+), 64 deletions(-)

diff --git a/pkgs/by-name/as/asdf-vm/package.nix b/pkgs/by-name/as/asdf-vm/package.nix
index 1acbce85e93a..91ffaaae3b44 100644
--- a/pkgs/by-name/as/asdf-vm/package.nix
+++ b/pkgs/by-name/as/asdf-vm/package.nix
@@ -1,89 +1,58 @@
 {
-  stdenv,
   lib,
+  stdenv,
+  buildGoModule,
   fetchFromGitHub,
   makeWrapper,
   installShellFiles,
-  bash,
-  curl,
-  git,
-  writeScript,
 }:
 
-let
-  asdfReshimFile = writeScript "asdf-reshim" ''
-    #!/usr/bin/env bash
-
-    # asdf-vm create "shim" file like this:
-    #
-    #    exec $ASDF_DIR/bin/asdf exec "node" "$@"
-    #
-    # So we should reshim all installed versions every time shell initialized,
-    # because $out always change
-
-    asdfDir="''${ASDF_DIR:-$HOME/.asdf}"
-    asdfDataDir="''${ASDF_DATA_DIR:-$HOME/.asdf}"
-
-    prevAsdfDirFilePath="$asdfDataDir/.nix-prev-asdf-dir-path"
-
-    if [ -r "$prevAsdfDirFilePath" ]; then
-      prevAsdfDir="$(cat "$prevAsdfDirFilePath")"
-    else
-      prevAsdfDir=""
-    fi
-
-    if [ "$prevAsdfDir" != "$asdfDir" ]; then
-      rm -rf "$asdfDataDir"/shims
-      "$asdfDir"/bin/asdf reshim
-      echo "$asdfDir" > "$prevAsdfDirFilePath"
-    fi
-  '';
-
-  asdfPrepareFile = writeScript "asdf-prepare" ''
-    ASDF_DIR="@asdfDir@"
-
-    source "$ASDF_DIR/asdf.sh"
-    ${asdfReshimFile}
-  '';
-in
-stdenv.mkDerivation rec {
+buildGoModule rec {
   pname = "asdf-vm";
-  version = "0.15.0";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "asdf-vm";
     repo = "asdf";
-    rev = "v${version}";
-    sha256 = "sha256-quDgoYi+3hZUEAzXWTHuL5UK1T+4o7+G67w0UzZOjJA=";
+    tag = "v${version}";
+    hash = "sha256-BBd+MiRISjMz2m29nNIakG79Oy1k7bZI/Q24QQNp5CY=";
   };
 
+  vendorHash = "sha256-gzlHXIzDYo4leP+37HgNrz5faIlrCLYA7AVSvZ6Uicc=";
+
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
   ];
 
-  buildInputs = [
-    bash
-    curl
-    git
-  ];
-
-  installPhase = ''
-    mkdir -p $out/share/asdf-vm
-    cp -r . $out/share/asdf-vm
+  # Tests have additional requirements
+  doCheck = false;
 
+  postInstall = ''
+    # Install profile.d script for environment setup
     mkdir -p $out/etc/profile.d
-    substitute ${asdfPrepareFile} $out/etc/profile.d/asdf-prepare.sh \
-      --replace "@asdfDir@" "$out/share/asdf-vm"
-
-    mkdir -p $out/bin
-    makeWrapper $out/share/asdf-vm/bin/asdf $out/bin/asdf \
-      --set ASDF_DIR $out/share/asdf-vm
-
+    cat > $out/etc/profile.d/asdf-prepare.sh <<'EOF'
+export ASDF_DIR="$out"
+export PATH="''${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"
+EOF
+
+    # Wrap the asdf binary to set ASDF_DIR
+    wrapProgram $out/bin/asdf \
+      --set ASDF_DIR $out
+
+    # Generate and install shell completions
+    mkdir -p $out/share/completions
+    
+    # Generate completions using the built asdf binary
+    $out/bin/asdf completion bash > $out/share/completions/asdf.bash || true
+    $out/bin/asdf completion zsh > $out/share/completions/_asdf || true
+    $out/bin/asdf completion fish > $out/share/completions/asdf.fish || true
+    
+    # Install completions to standard locations
     installShellCompletion --cmd asdf \
-      --zsh completions/_asdf \
-      --fish completions/asdf.fish \
-      --bash completions/asdf.bash
+      --bash $out/share/completions/asdf.bash \
+      --zsh $out/share/completions/_asdf \
+      --fish $out/share/completions/asdf.fish
   '';
 
   meta = with lib; {
