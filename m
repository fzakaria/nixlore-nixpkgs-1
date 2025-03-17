From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/tests: add an OCI image test
Date: Mon, 17 Mar 2025 10:13:21 +0000
Message-ID: <390624.patch.568ee61a95b0@nixpkgs.nixlore.dev>
In-Reply-To: <390624@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624/commits/568ee61a95b0fdbd0b4fb74f13945dd8409ea9c8
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a NixOS test that exercises the reworked OCI functionality by
executing OCI images via Docker.
---
 doc/release-notes/rl-2511.section.md |  2 +-
 nixos/tests/all-tests.nix            |  3 +-
 nixos/tests/oci-tools.nix            | 64 ++++++++++++++++++++++++++++
 pkgs/build-support/oci/default.nix   | 28 ++++++++----
 4 files changed, 85 insertions(+), 12 deletions(-)
 create mode 100644 nixos/tests/oci-tools.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index ccd55884ea4c..8a8b17f19071 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -263,7 +263,7 @@
 - `python3Packages.duckduckgo-search` has been updated to v9+ and therefore has been renamed to ddgs.
   Use `python3Packages.ddgs` instead.
   See [release note for v9.0.0](https://github.com/deedy5/ddgs/releases/tag/v9.0.0)
-  
+
 - The `ociTools` builder set has been reworked to support building OCI images according to the [v1.2 runtime specification](https://opencontainers.org/posts/blog/2024-02-18-oci-runtime-spec-v1-2/).
   The interface of the new `ociTools.buildImage` and `ociTools.buildLayeredImage` are drop-in-compatible with their `dockerTools` counterparts. Additionally, a generic `ociTools.toOCIImage` builder
   has been added that converts Docker-style tarball images to OCI directories or tarballs.
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 80b652004d52..4fab9ef4708f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1,11 +1,9 @@
 {
   system,
   pkgs,
-
   # Projects the test configuration into a the desired value; usually
   # the test runner: `config: config.test`.
   callTest,
-
 }:
 # The return value of this function will be an attrset with arbitrary depth and
 # the `anything` returned by callTest at its test leaves.
@@ -1108,6 +1106,7 @@ in
   nzbhydra2 = runTest ./nzbhydra2.nix;
   obs-studio = runTest ./obs-studio.nix;
   oci-containers = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./oci-containers.nix { };
+  oci-tools = handleTest ./oci-tools.nix { };
   ocis = runTest ./ocis.nix;
   ocsinventory-agent = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./ocsinventory-agent.nix { };
   octoprint = runTest ./octoprint.nix;
diff --git a/nixos/tests/oci-tools.nix b/nixos/tests/oci-tools.nix
new file mode 100644
index 000000000000..629e504f4796
--- /dev/null
+++ b/nixos/tests/oci-tools.nix
@@ -0,0 +1,64 @@
+# This test creates a simple image with `ociTools` and sees if it executes.
+
+import ./make-test-python.nix (
+  { pkgs, lib, ... }:
+  let
+    basicImage = pkgs.ociTools.buildImage {
+      name = "bash";
+      tag = "latest";
+      copyToRoot = [ pkgs.bash ];
+      extraOCIArgs.outputFormat = "tarball";
+    };
+
+    layeredImage = pkgs.ociTools.buildLayeredImage rec {
+      name = "layered-animals";
+      tag = "latest";
+      contents = [
+        pkgs.cowsay
+        pkgs.ponysay
+      ];
+      extraOCIArgs.name = name;
+    };
+
+    convertedImage = pkgs.ociTools.toOCIImage {
+      # runs `hello`.
+      docker-tarball = pkgs.dockerTools.examples.layered-image;
+    };
+  in
+  {
+    name = "oci-tools";
+    meta.maintainers = [ pkgs.lib.maintainers.msanft ];
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        virtualisation = {
+          diskSize = 3072;
+          docker.enable = true;
+        };
+        environment.systemPackages = [ pkgs.skopeo ];
+      };
+
+    testScript = ''
+      machine.wait_for_unit("sockets.target")
+
+      with subtest("Image conversion works"):
+          with subtest("assumption"):
+              machine.succeed("skopeo copy oci:${convertedImage} docker-daemon:hello:latest --insecure-policy")
+              machine.succeed("docker run --rm hello | grep -i hello")
+              machine.succeed("docker image rm hello:latest")
+
+      with subtest("Basic image building works"):
+          with subtest("assumption"):
+              machine.succeed("skopeo copy oci-archive:${basicImage} docker-daemon:bash:latest --insecure-policy")
+              machine.succeed("docker run --rm bash ${lib.getExe pkgs.bash} -c 'echo hello' | grep -i hello")
+              machine.succeed("docker image rm bash:latest")
+
+      with subtest("Layered image building works"):
+          with subtest("assumption"):
+              machine.succeed("skopeo copy oci:${layeredImage} docker-daemon:layered-animals:latest --insecure-policy")
+              machine.succeed("docker run --rm layered-animals ${lib.getExe pkgs.cowsay} 'hello' | grep -i hello")
+              machine.succeed("docker image rm layered-animals:latest")
+    '';
+  }
+)
diff --git a/pkgs/build-support/oci/default.nix b/pkgs/build-support/oci/default.nix
index 91c448b5bc5e..77fb931926ad 100644
--- a/pkgs/build-support/oci/default.nix
+++ b/pkgs/build-support/oci/default.nix
@@ -6,6 +6,7 @@
   writeText,
   writeClosure,
   runCommand,
+  nixosTests,
 }:
 
 rec {
@@ -29,24 +30,24 @@ rec {
       outputFormat ? "directory",
     }:
     let
-      pname =
+      outputName =
         if name != null then
           name
         else if lib.hasAttr "name" docker-tarball then
           "${lib.strings.removeSuffix ".tar.gz" docker-tarball.name}-oci"
         else
-          throw "name must be provided if the `docker-tarball` input does not have a name attribute";
+          throw "The `name` argument attribute must be provided if the `docker-tarball` input does not have a `name` attribute";
 
       skopeoOutputFormats = {
         directory = "oci";
         tarball = "oci-archive";
       };
       skopeoOutputFormat =
-        skopeoOutputFormats."${outputFormat}" or throw
-          "`outputFormat` must be one of: ${lib.concatStringsSep ", " (lib.attrNames skopeoOutputFormats)}";
+        skopeoOutputFormats."${outputFormat}"
+          or (throw "`outputFormat` must be one of: ${lib.concatStringsSep ", " (lib.attrNames skopeoOutputFormats)}");
     in
     stdenvNoCC.mkDerivation {
-      inherit pname;
+      name = outputName;
       src = docker-tarball;
       dontUnpack = true;
       nativeBuildInputs = [ skopeo ];
@@ -62,10 +63,15 @@ rec {
   # Convenience bindings for drop-in compatibility with `dockerTools`.
   mkDockerToolsDropin =
     target: args:
-    toOCIImage {
-      docker-tarball = (dockerTools."${target}" args);
-    }
-    // args.extraOCIArgs or { };
+    let
+      dockerToolsArgs = lib.removeAttrs args [ "extraOCIArgs" ];
+    in
+    toOCIImage (
+      {
+        docker-tarball = (dockerTools."${target}" dockerToolsArgs);
+      }
+      // (args.extraOCIArgs or { })
+    );
 
   buildImage = mkDockerToolsDropin "buildImage";
   buildLayeredImage = mkDockerToolsDropin "buildLayeredImage";
@@ -212,4 +218,8 @@ rec {
           xargs tar c < ${writeClosure args} | tar -xC $out/rootfs/
         ''
       );
+
+  tests = {
+    inherit (nixosTests) oci-tools;
+  };
 }
