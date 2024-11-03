From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fider: init at 0.24.0
Date: Sun, 03 Nov 2024 11:28:39 +0000
Message-ID: <353346.patch.2ee9c181c538@nixpkgs.nixlore.dev>
In-Reply-To: <353346@nixpkgs.nixlore.dev>
References: <353346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353346/commits/2ee9c181c53878896458b0a111945df6567565af
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Niklas Korz <niklas@niklaskorz.de>
---
 .../fi/fider/0001-disable-etc-copy.patch      |  12 +++
 pkgs/by-name/fi/fider/frontend.nix            |  42 ++++++++
 pkgs/by-name/fi/fider/package.nix             | 101 ++++++++++++++++++
 pkgs/by-name/fi/fider/server.nix              |  30 ++++++
 4 files changed, 185 insertions(+)
 create mode 100644 pkgs/by-name/fi/fider/0001-disable-etc-copy.patch
 create mode 100644 pkgs/by-name/fi/fider/frontend.nix
 create mode 100644 pkgs/by-name/fi/fider/package.nix
 create mode 100644 pkgs/by-name/fi/fider/server.nix

diff --git a/pkgs/by-name/fi/fider/0001-disable-etc-copy.patch b/pkgs/by-name/fi/fider/0001-disable-etc-copy.patch
new file mode 100644
index 000000000000..f35c626621fc
--- /dev/null
+++ b/pkgs/by-name/fi/fider/0001-disable-etc-copy.patch
@@ -0,0 +1,12 @@
+diff --git a/app/cmd/server.go b/app/cmd/server.go
+index fcfbeec2..71f01c9d 100644
+--- a/app/cmd/server.go
++++ b/app/cmd/server.go
+@@ -46,7 +46,6 @@ func RunServer() int {
+ 		})
+ 	}
+ 
+-	copyEtcFiles(ctx)
+ 	startJobs(ctx)
+ 
+ 	e := routes(web.New())
diff --git a/pkgs/by-name/fi/fider/frontend.nix b/pkgs/by-name/fi/fider/frontend.nix
new file mode 100644
index 000000000000..1361c3f5bee0
--- /dev/null
+++ b/pkgs/by-name/fi/fider/frontend.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  esbuild,
+  buildNpmPackage,
+
+  pname,
+  version,
+  src,
+  npmDepsHash,
+}:
+
+buildNpmPackage {
+  inherit version src npmDepsHash;
+  pname = "${pname}-frontend";
+
+  nativeBuildInputs = [ esbuild ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    npx lingui extract public/
+    npx lingui compile
+    NODE_ENV=production node esbuild.config.js
+    NODE_ENV=production npx webpack-cli
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r dist ssr.js favicon.png robots.txt $out/
+
+    runHook postInstall
+  '';
+
+  env = {
+    PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = 1;
+    ESBUILD_BINARY_PATH = lib.getExe esbuild;
+  };
+}
diff --git a/pkgs/by-name/fi/fider/package.nix b/pkgs/by-name/fi/fider/package.nix
new file mode 100644
index 000000000000..3fc6a3864efc
--- /dev/null
+++ b/pkgs/by-name/fi/fider/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  callPackage,
+  esbuild,
+  buildGoModule,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "fider";
+  version = "0.24.0";
+
+  src = fetchFromGitHub {
+    owner = "getfider";
+    repo = "fider";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nzOplwsE0ppmxbTrNAgePnIQIAD/5Uu4gXlebFKWGfc=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  # Allow easier version overrides, e.g.:
+  # pkgs.fider.overrideAttrs (prev: {
+  #   version = "...";
+  #   src = prev.src.override {
+  #     hash = "...";
+  #   };
+  #   vendorHash = "...";
+  #   npmDepsHash = "...";
+  # })
+  vendorHash = "sha256-CfopU72fpXiTaBtdf9A57Wb+flDu2XEtTISxImeJLL0=";
+  npmDepsHash = "sha256-gnboT5WQzftOCZ2Ouuza7bqpxJf+Zs7OWC8OHMZNHvw=";
+
+  server = callPackage ./server.nix {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      vendorHash
+      ;
+  };
+  frontend = callPackage ./frontend.nix {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      npmDepsHash
+      ;
+    # We specify the esbuild override here instead of in frontend.nix so end users can
+    # again easily override it if necessary, for example when changing to an unreleased
+    # version of fider requiring a newer esbuild than specified here:
+    # pkgs.fider.overrideAttrs (prev: {
+    #   frontend = prev.frontend.override {
+    #     esbuild = ...;
+    #   };
+    # })
+    esbuild = esbuild.override {
+      buildGoModule =
+        args:
+        buildGoModule (
+          args
+          // rec {
+            version = "0.14.38";
+            src = fetchFromGitHub {
+              owner = "evanw";
+              repo = "esbuild";
+              tag = "v${version}";
+              hash = "sha256-rvMi1oC7qGidvi4zrm9KCMMntu6LJGVOGN6VmU2ivQE=";
+            };
+            vendorHash = "sha256-QPkBR+FscUc3jOvH7olcGUhM6OW4vxawmNJuRQxPuGs=";
+          }
+        );
+    };
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/etc
+    cp -r locale views migrations $out/
+    cp -r etc/*.md $out/etc/
+    ln -s ${finalAttrs.server}/* $out/
+    ln -s ${finalAttrs.frontend}/* $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open platform to collect and prioritize feedback";
+    homepage = "https://github.com/getfider/fider";
+    changelog = "https://github.com/getfider/fider/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "fider";
+    maintainers = with lib.maintainers; [
+      drupol
+      niklaskorz
+    ];
+  };
+})
diff --git a/pkgs/by-name/fi/fider/server.nix b/pkgs/by-name/fi/fider/server.nix
new file mode 100644
index 000000000000..1d2106949af8
--- /dev/null
+++ b/pkgs/by-name/fi/fider/server.nix
@@ -0,0 +1,30 @@
+{
+  buildGoModule,
+
+  pname,
+  version,
+  src,
+  vendorHash,
+}:
+
+buildGoModule {
+  inherit version src vendorHash;
+  pname = "${pname}-server";
+
+  patches = [
+    ./0001-disable-etc-copy.patch
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  doCheck = false; # requires a running PostgreSQL database
+
+  # preCheck = ''
+  #   set -o allexport
+  #   source ./.test.env
+  #   set +o allexport
+  # '';
+}
