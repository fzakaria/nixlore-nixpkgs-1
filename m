From: "Nathan Warner" <nathan@frcv.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] treefmt
Date: Wed, 09 Jul 2025 17:53:53 +0000
Message-ID: <423851.patch.8ad5969c3b0c@nixpkgs.nixlore.dev>
In-Reply-To: <423851@nixpkgs.nixlore.dev>
References: <423851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423851/commits/8ad5969c3b0cb0e7fce44804a9f5c06dec568111
X-GitHub-Login: itsamenathan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asdf-vm/package.nix | 44 ++++++++++++++---------------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/as/asdf-vm/package.nix b/pkgs/by-name/as/asdf-vm/package.nix
index 91ffaaae3b44..46d0402c6455 100644
--- a/pkgs/by-name/as/asdf-vm/package.nix
+++ b/pkgs/by-name/as/asdf-vm/package.nix
@@ -29,30 +29,30 @@ buildGoModule rec {
   doCheck = false;
 
   postInstall = ''
-    # Install profile.d script for environment setup
-    mkdir -p $out/etc/profile.d
-    cat > $out/etc/profile.d/asdf-prepare.sh <<'EOF'
-export ASDF_DIR="$out"
-export PATH="''${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"
-EOF
+        # Install profile.d script for environment setup
+        mkdir -p $out/etc/profile.d
+        cat > $out/etc/profile.d/asdf-prepare.sh <<'EOF'
+    export ASDF_DIR="$out"
+    export PATH="''${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"
+    EOF
 
-    # Wrap the asdf binary to set ASDF_DIR
-    wrapProgram $out/bin/asdf \
-      --set ASDF_DIR $out
+        # Wrap the asdf binary to set ASDF_DIR
+        wrapProgram $out/bin/asdf \
+          --set ASDF_DIR $out
 
-    # Generate and install shell completions
-    mkdir -p $out/share/completions
-    
-    # Generate completions using the built asdf binary
-    $out/bin/asdf completion bash > $out/share/completions/asdf.bash || true
-    $out/bin/asdf completion zsh > $out/share/completions/_asdf || true
-    $out/bin/asdf completion fish > $out/share/completions/asdf.fish || true
-    
-    # Install completions to standard locations
-    installShellCompletion --cmd asdf \
-      --bash $out/share/completions/asdf.bash \
-      --zsh $out/share/completions/_asdf \
-      --fish $out/share/completions/asdf.fish
+        # Generate and install shell completions
+        mkdir -p $out/share/completions
+
+        # Generate completions using the built asdf binary
+        $out/bin/asdf completion bash > $out/share/completions/asdf.bash || true
+        $out/bin/asdf completion zsh > $out/share/completions/_asdf || true
+        $out/bin/asdf completion fish > $out/share/completions/asdf.fish || true
+
+        # Install completions to standard locations
+        installShellCompletion --cmd asdf \
+          --bash $out/share/completions/asdf.bash \
+          --zsh $out/share/completions/_asdf \
+          --fish $out/share/completions/asdf.fish
   '';
 
   meta = with lib; {
