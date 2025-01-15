From: "Nathan Jaremko" <nathan.jaremko@getcensus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add osv and parquet derivations
Date: Wed, 15 Jan 2025 14:38:29 +0000
Message-ID: <374073.patch.0c1dc9d21adb@nixpkgs.nixlore.dev>
In-Reply-To: <374073@nixpkgs.nixlore.dev>
References: <374073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374073/commits/0c1dc9d21adb88d7c827cab6be25dc877725da83
X-GitHub-Login: njaremko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/gem-config/default.nix       | 102 ++++++++++++++++++
 1 file changed, 102 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 618fbfdd19d5..10c42a570b1d 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -629,6 +629,57 @@ in
     '';
   };
 
+  osv = attrs: {
+    # Basic config
+    dontBuild = false;
+    CARGO_HOME = "${placeholder "out"}/.cargo";
+
+    # Build inputs
+    nativeBuildInputs = [
+      cargo
+      rustc
+      rustPlatform.cargoSetupHook
+      rustPlatform.bindgenHook
+    ];
+
+    # Cargo dependencies
+    cargoDeps = rustPlatform.fetchCargoTarball {
+      pname = "osv-deps-cargo-tarball";
+      version = attrs.version;
+      hash = "sha256-4foO8KxVhbi/8mFn9fMxBg0JwFCdevIbdyseG40K1+U=";
+      src = stdenv.mkDerivation {
+        inherit (buildRubyGem {
+          inherit (attrs) gemName version source;
+        })
+          name
+          src
+          unpackPhase
+          nativeBuildInputs
+          ;
+        installPhase = ''
+          mkdir -p $out/ext/osv/.cargo
+          cp -R ./Cargo.* $out/
+          cp -R ./ext/osv/* $out/ext/osv/
+        '';
+      };
+    };
+
+    # Build hooks
+    preBuild = ''
+      mkdir -p $CARGO_HOME/.cargo
+      cp ../.cargo/config.toml $CARGO_HOME/config.toml
+    '';
+
+    postInstall = ''
+      find $out -type f -name .rustc_info.json -delete
+    '';
+
+    # Cleanup
+    disallowedReferences = [
+      rustc.unwrapped
+    ];
+  };
+
   ovirt-engine-sdk = attrs: {
     buildInputs = [ curl libxml2 ];
     dontBuild = false;
@@ -648,6 +699,57 @@ in
     buildInputs = [ curl ];
   };
 
+  parquet = attrs: {
+    # Basic config
+    dontBuild = false;
+    CARGO_HOME = "${placeholder "out"}/.cargo";
+
+    # Build inputs
+    nativeBuildInputs = [
+      cargo
+      rustc
+      rustPlatform.cargoSetupHook
+      rustPlatform.bindgenHook
+    ];
+
+    # Cargo dependencies
+    cargoDeps = rustPlatform.fetchCargoTarball {
+      pname = "parquet-deps-cargo-tarball";
+      version = attrs.version;
+      hash = "sha256-jfx6cpu11rkwBhhh37cWI/6hrzsw/YCWW9+5aoezzww=";
+      src = stdenv.mkDerivation {
+        inherit (buildRubyGem {
+          inherit (attrs) gemName version source;
+        })
+          name
+          src
+          unpackPhase
+          nativeBuildInputs
+          ;
+        installPhase = ''
+          mkdir -p $out/ext/parquet/.cargo
+          cp -R ./Cargo.* $out/
+          cp -R ./ext/parquet/* $out/ext/parquet/
+        '';
+      };
+    };
+
+    # Build hooks
+    preBuild = ''
+      mkdir -p $CARGO_HOME/.cargo
+      cp ../.cargo/config.toml $CARGO_HOME/config.toml
+    '';
+
+    postInstall = ''
+      find $out -type f -name .rustc_info.json -delete
+    '';
+
+    # Cleanup
+    disallowedReferences = [
+      rustc.unwrapped
+    ];
+  };
+
   pcaprub = attrs: {
     buildInputs = [ libpcap ];
   };
