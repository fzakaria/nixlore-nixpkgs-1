From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: fix some broken Go position-independent executables
Date: Sun, 29 Jun 2025 14:10:58 +0000
Message-ID: <421003.patch.96697ce0bd45@nixpkgs.nixlore.dev>
In-Reply-To: <421003@nixpkgs.nixlore.dev>
References: <421003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421003/commits/96697ce0bd45693f3a44b73aac4148d248098a93
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Go packages, in particular ones with custom build phases, do not pick up
the custom ldflags used to specify the dynamic loader. Disable the PIE
hardening option for them so they don't break when it is enabled by default.
---
 pkgs/applications/networking/cluster/k3s/builder.nix       | 2 ++
 .../applications/networking/cluster/kubernetes/default.nix | 2 ++
 pkgs/applications/networking/syncthing/default.nix         | 2 ++
 pkgs/applications/virtualization/singularity/generic.nix   | 7 +++++--
 pkgs/by-name/cw/cwtch/package.nix                          | 2 ++
 pkgs/by-name/da/dae/package.nix                            | 1 +
 pkgs/by-name/da/daed/package.nix                           | 5 ++++-
 pkgs/by-name/di/direnv/package.nix                         | 2 ++
 pkgs/by-name/fl/flyctl/package.nix                         | 2 ++
 pkgs/by-name/gi/git-lfs/package.nix                        | 2 ++
 pkgs/by-name/ku/kubo-fs-repo-migrations/package.nix        | 2 ++
 pkgs/by-name/li/lipo-go/package.nix                        | 2 ++
 pkgs/by-name/mo/mobsql/package.nix                         | 2 ++
 pkgs/by-name/po/podman/package.nix                         | 2 ++
 pkgs/by-name/ss/ssh-to-age/package.nix                     | 2 +-
 pkgs/by-name/ti/tinygo/package.nix                         | 2 ++
 pkgs/by-name/vi/vikunja/package.nix                        | 2 ++
 pkgs/by-name/wi/wireguard-go/package.nix                   | 2 ++
 18 files changed, 39 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index e2662f989452..e3e7d6501e06 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -415,6 +415,8 @@ buildGoModule rec {
     k3sBundle
   ];
 
+  hardeningDisable = [ "pie" ];
+
   # We override most of buildPhase due to peculiarities in k3s's build.
   # Specifically, it has a 'go generate' which runs part of the package. See
   # this comment:
diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
index 54b88925986b..23086d5fd450 100644
--- a/pkgs/applications/networking/cluster/kubernetes/default.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/default.nix
@@ -35,6 +35,8 @@ buildGoModule (finalAttrs: {
 
   doCheck = false;
 
+  hardeningDisable = [ "pie" ];
+
   nativeBuildInputs = [
     makeWrapper
     which
diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index ed806e43de99..fe05753b0d7a 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -41,6 +41,8 @@ let
 
       doCheck = false;
 
+      hardeningDisable = [ "pie" ];
+
       BUILD_USER = "nix";
       BUILD_HOST = "nix";
 
diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index f0e6af36de96..f93587bc111a 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -195,8 +195,11 @@ in
     )
     ++ extraConfigureFlags;
 
-  # causes redefinition of _FORTIFY_SOURCE
-  hardeningDisable = [ "fortify3" ];
+  hardeningDisable = [
+    # causes redefinition of _FORTIFY_SOURCE
+    "fortify3"
+    "pie"
+  ];
 
   # Packages to provide fallback bin paths
   # to the Apptainer/Singularity container runtime default PATHs.
diff --git a/pkgs/by-name/cw/cwtch/package.nix b/pkgs/by-name/cw/cwtch/package.nix
index c7eb92c10e44..f60f618e2ad7 100644
--- a/pkgs/by-name/cw/cwtch/package.nix
+++ b/pkgs/by-name/cw/cwtch/package.nix
@@ -22,6 +22,8 @@ buildGoModule rec {
     }
   );
 
+  hardeningDisable = [ "pie" ];
+
   postPatch = ''
     substituteInPlace Makefile \
       --replace-fail '$(shell git describe --tags)' v${version} \
diff --git a/pkgs/by-name/da/dae/package.nix b/pkgs/by-name/da/dae/package.nix
index 1d73bd57a9cc..fee10b86557e 100644
--- a/pkgs/by-name/da/dae/package.nix
+++ b/pkgs/by-name/da/dae/package.nix
@@ -25,6 +25,7 @@ buildGoModule rec {
   nativeBuildInputs = [ clang ];
 
   hardeningDisable = [
+    "pie"
     "zerocallusedregs"
   ];
 
diff --git a/pkgs/by-name/da/daed/package.nix b/pkgs/by-name/da/daed/package.nix
index 5fcd7389b94d..c0a8efba9e47 100644
--- a/pkgs/by-name/da/daed/package.nix
+++ b/pkgs/by-name/da/daed/package.nix
@@ -69,7 +69,10 @@ buildGoModule rec {
 
   nativeBuildInputs = [ clang ];
 
-  hardeningDisable = [ "zerocallusedregs" ];
+  hardeningDisable = [
+    "pie"
+    "zerocallusedregs"
+  ];
 
   prePatch = ''
     substituteInPlace Makefile \
diff --git a/pkgs/by-name/di/direnv/package.nix b/pkgs/by-name/di/direnv/package.nix
index 06bcfa467f36..08c5da18d4e5 100644
--- a/pkgs/by-name/di/direnv/package.nix
+++ b/pkgs/by-name/di/direnv/package.nix
@@ -25,6 +25,8 @@ buildGoModule rec {
   # we have no bash at the moment for windows
   BASH_PATH = lib.optionalString (!stdenv.hostPlatform.isWindows) "${bash}/bin/bash";
 
+  hardeningDisable = [ "pie" ];
+
   # replace the build phase to use the GNUMakefile instead
   buildPhase = ''
     make BASH_PATH=$BASH_PATH
diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
index 2b029b290541..4c8315636318 100644
--- a/pkgs/by-name/fl/flyctl/package.nix
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -22,6 +22,8 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
+  hardeningDisable = [ "pie" ];
+
   ldflags = [
     "-s"
     "-w"
diff --git a/pkgs/by-name/gi/git-lfs/package.nix b/pkgs/by-name/gi/git-lfs/package.nix
index 42d7b2b17abc..00d03fa3573d 100644
--- a/pkgs/by-name/gi/git-lfs/package.nix
+++ b/pkgs/by-name/gi/git-lfs/package.nix
@@ -23,6 +23,8 @@ buildGoModule rec {
 
   vendorHash = "sha256-JT0r/hs7ZRtsYh4aXy+v8BjwiLvRJ10e4yRirqmWVW0=";
 
+  hardeningDisable = [ "pie" ];
+
   nativeBuildInputs = [
     asciidoctor
     installShellFiles
diff --git a/pkgs/by-name/ku/kubo-fs-repo-migrations/package.nix b/pkgs/by-name/ku/kubo-fs-repo-migrations/package.nix
index 2285e65c80d0..94ad9d78fce2 100644
--- a/pkgs/by-name/ku/kubo-fs-repo-migrations/package.nix
+++ b/pkgs/by-name/ku/kubo-fs-repo-migrations/package.nix
@@ -28,6 +28,8 @@ let
       sourceRoot = "${src.name}/${pname}";
       vendorHash = null;
 
+      hardeningDisable = [ "pie" ];
+
       # Fix build on Go 1.17 and later: panic: qtls.ClientHelloInfo doesn't match
       # See https://github.com/ipfs/fs-repo-migrations/pull/163
       postPatch =
diff --git a/pkgs/by-name/li/lipo-go/package.nix b/pkgs/by-name/li/lipo-go/package.nix
index 3375419968d6..189036c51871 100644
--- a/pkgs/by-name/li/lipo-go/package.nix
+++ b/pkgs/by-name/li/lipo-go/package.nix
@@ -18,6 +18,8 @@ buildGoModule (finalAttrs: {
   };
   vendorHash = "sha256-7M6CRxJd4fgYQLJDkNa3ds3f7jOp3dyloOZtwMtCBQk=";
 
+  hardeningDisable = [ "pie" ];
+
   buildPhase = ''
     runHook preBuild
 
diff --git a/pkgs/by-name/mo/mobsql/package.nix b/pkgs/by-name/mo/mobsql/package.nix
index 9332d56db5a2..2c0e6988ceee 100644
--- a/pkgs/by-name/mo/mobsql/package.nix
+++ b/pkgs/by-name/mo/mobsql/package.nix
@@ -17,6 +17,8 @@ buildGoModule rec {
   };
   vendorHash = "sha256-YqduGY9c4zRQscjqze3ZOAB8EYj+0/6V7NceRwLe3DY=";
 
+  hardeningDisable = [ "pie" ];
+
   buildInputs = [ sqlite ];
 
   buildPhase = ''
diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 810b6e6895e7..44d6d920006e 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -96,6 +96,8 @@ buildGoModule rec {
 
   doCheck = false;
 
+  hardeningDisable = [ "pie" ];
+
   outputs = [
     "out"
     "man"
diff --git a/pkgs/by-name/ss/ssh-to-age/package.nix b/pkgs/by-name/ss/ssh-to-age/package.nix
index db0e49155c7d..0dfea38d239b 100644
--- a/pkgs/by-name/ss/ssh-to-age/package.nix
+++ b/pkgs/by-name/ss/ssh-to-age/package.nix
@@ -19,7 +19,7 @@ buildGoModule rec {
 
   checkPhase = ''
     runHook preCheck
-    go test ./...
+    buildGoDir test ./...
     runHook postCheck
   '';
 
diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
index e32871b6a40d..2048ee3273c0 100644
--- a/pkgs/by-name/ti/tinygo/package.nix
+++ b/pkgs/by-name/ti/tinygo/package.nix
@@ -70,6 +70,8 @@ buildGoModule rec {
   doCheck = (stdenv.buildPlatform.canExecute stdenv.hostPlatform);
   inherit tinygoTests;
 
+  hardeningDisable = [ "pie" ];
+
   allowGoReference = true;
   ldflags = [
     "-X github.com/tinygo-org/tinygo/goenv.TINYGOROOT=${placeholder "out"}/share/tinygo"
diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index 1096639899de..c2cd682e2e54 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -95,6 +95,8 @@ buildGoModule {
 
   inherit frontend;
 
+  hardeningDisable = [ "pie" ];
+
   prePatch = ''
     cp -r ${frontend} frontend/dist
   '';
diff --git a/pkgs/by-name/wi/wireguard-go/package.nix b/pkgs/by-name/wi/wireguard-go/package.nix
index b77c1ea2f827..8947da3d03d3 100644
--- a/pkgs/by-name/wi/wireguard-go/package.nix
+++ b/pkgs/by-name/wi/wireguard-go/package.nix
@@ -31,6 +31,8 @@ buildGoModule (
 
     vendorHash = "sha256-RqZ/3+Xus5N1raiUTUpiKVBs/lrJQcSwr1dJib2ytwc=";
 
+    hardeningDisable = [ "pie" ];
+
     subPackages = [ "." ];
 
     ldflags = [ "-s" ];
