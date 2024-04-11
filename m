From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/security/ca: add support for hashed certificates
Date: Thu, 11 Apr 2024 02:32:20 +0000
Message-ID: <303265.patch.6fda2410533d@nixpkgs.nixlore.dev>
In-Reply-To: <303265@nixpkgs.nixlore.dev>
References: <303265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303265/commits/6fda2410533d1e868887753d5f59023c0e1c2fbd
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some applications, such as steam games, look for individual hashed certificates in /etc/ssl/certs
---
 nixos/modules/security/ca.nix     | 28 ++++++++++++++++++++++++++--
 pkgs/data/misc/cacert/default.nix |  9 ++++++++-
 2 files changed, 34 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
index 8aae6eb3f29b..29593ef15927 100644
--- a/nixos/modules/security/ca.nix
+++ b/nixos/modules/security/ca.nix
@@ -35,6 +35,16 @@ in
       certificates themselves. This can have security consequences depending on your usecases
     '';
 
+    security.pki.useHashedCertificates = mkOption {
+      type = types.bool;
+      default = false;
+      example = true;
+      description = ''
+        Some applications, such as steam games, look for individual hashed certificates
+        instead of a CA bundle. This option creates the certificates in {file}`/etc/ssl/certs/`.
+      '';
+    };
+
     security.pki.certificateFiles = mkOption {
       type = types.listOf types.path;
       default = [];
@@ -86,7 +96,9 @@ in
 
   };
 
-  config = mkIf cfg.installCACerts {
+  config = mkMerge [
+
+  (mkIf cfg.installCACerts {
 
     # NixOS canonical location + Debian/Ubuntu/Arch/Gentoo compatibility.
     environment.etc."ssl/certs/ca-certificates.crt".source = caBundle;
@@ -100,6 +112,18 @@ in
     # P11-Kit trust source.
     environment.etc."ssl/trust-source".source = "${cacertPackage.p11kit}/etc/ssl/trust-source";
 
-  };
+  })
+
+  (mkIf cfg.useHashedCertificates {
+    # Link all certificates in the hashed output to /etc/ssl/certs
+    environment.etc = let
+      hashed = "${pkgs.cacert.hashed}/etc/ssl/certs";
+    in lib.mapAttrs' (name: _: {
+      name = "ssl/certs/${name}";
+      value = { source = "${hashed}/${name}"; };
+    }) (builtins.readDir hashed);
+  })
+
+  ];
 
 }
diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
index be45a9c46467..4c596e85b934 100644
--- a/pkgs/data/misc/cacert/default.nix
+++ b/pkgs/data/misc/cacert/default.nix
@@ -60,12 +60,13 @@ stdenv.mkDerivation rec {
 
   src = certdata;
 
-  outputs = [ "out" "unbundled" "p11kit" ];
+  outputs = [ "out" "unbundled" "p11kit" "hashed" ];
 
   nativeBuildInputs = [ buildcatrust ];
 
   buildPhase = ''
     mkdir unbundled
+    mkdir hashed
     buildcatrust \
       --certdata_input certdata.txt \
       --ca_bundle_input "${extraCertificatesBundle}" ${lib.escapeShellArgs (map (arg: "${arg}") extraCertificateFiles)} \
@@ -73,6 +74,7 @@ stdenv.mkDerivation rec {
       --ca_bundle_output ca-bundle.crt \
       --ca_standard_bundle_output ca-no-trust-rules-bundle.crt \
       --ca_unpacked_output unbundled \
+      --ca_hashed_unpacked_output hashed \
       --p11kit_output ca-bundle.trust.p11-kit
   '';
 
@@ -87,6 +89,11 @@ stdenv.mkDerivation rec {
 
     # install individual certs in unbundled output
     install -D -t "$unbundled/etc/ssl/certs" unbundled/*.crt
+
+    # install hashed certs in hashed output
+    # use cp as install doesn't copy symlinks
+    mkdir -p $hashed/etc/ssl/certs/
+    cp -P hashed/* $hashed/etc/ssl/certs/
   '';
 
   setupHook = ./setup-hook.sh;
