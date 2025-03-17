From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] doc: rework ociTools section
Date: Mon, 17 Mar 2025 10:13:19 +0000
Message-ID: <390624.patch.ad63c2a50de2@nixpkgs.nixlore.dev>
In-Reply-To: <390624@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624/commits/ad63c2a50de291934c09396075c98485e9961ee1
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This aligns the ociTools documentation with the refactoring to the
Docker-based conversion builds.
---
 doc/build-helpers/images/ocitools.section.md | 147 ++++++++++---------
 doc/redirects.json                           |  48 ++++--
 2 files changed, 110 insertions(+), 85 deletions(-)

diff --git a/doc/build-helpers/images/ocitools.section.md b/doc/build-helpers/images/ocitools.section.md
index 88011bda79e1..0f3a27c8b901 100644
--- a/doc/build-helpers/images/ocitools.section.md
+++ b/doc/build-helpers/images/ocitools.section.md
@@ -1,106 +1,113 @@
 # pkgs.ociTools {#sec-pkgs-ociTools}
 
-`pkgs.ociTools` is a set of functions for creating runtime container bundles according to the [OCI runtime specification v1.0.0](https://github.com/opencontainers/runtime-spec/blob/v1.0.0/spec.md).
-It makes no assumptions about the container runner you choose to use to run the created container.
+`pkgs.ociTools` is a set of functions for creating runtime container bundles according to the [OCI runtime specification v1.2](https://opencontainers.org/posts/blog/2024-02-18-oci-runtime-spec-v1-2/),
+also referred to as "OCI Images".
 
-The set of functions in `pkgs.ociTools` currently does not handle the [OCI image specification](https://github.com/opencontainers/image-spec).
+For `ociTools.buildImage`, and `ociTools.buildLayeredImage`, it is a drop-in replacement for [](#sec-pkgs-dockerTools).
 
-At a high-level an OCI implementation would download an OCI Image then unpack that image into an OCI Runtime filesystem bundle.
-At this point the OCI Runtime Bundle would be run by an OCI Runtime.
-`pkgs.ociTools` provides utilities to create OCI Runtime bundles.
+## buildImage {#ssec-pkgs-ociTools-buildImage}
 
-## buildContainer {#ssec-pkgs-ociTools-buildContainer}
+This function can be used interchangeably with `dockerTools.buildImage` to build an OCI image.
 
-This function creates an OCI runtime container (consisting of a `config.json` and a root filesystem directory) that runs a single command inside of it.
-The nix store of the container will contain all referenced dependencies of the given command.
+Additional, OCI-specific arguments can be passed via `extraOCIArgs`. See [](#ssec-pkgs-ociTools-toOCIImage) for a description of what these arguments can be.
 
-This function has an assumption that the container will run on POSIX platforms, and sets configurations (such as the user running the process or certain mounts) according to this assumption.
-Because of this, a container built with `buildContainer` will not work on Windows or other non-POSIX platforms without modifications to the container configuration.
-These modifications aren't supported by `buildContainer`.
+### Examples {#ssec-pkgs-ociTools-buildImage-examples}
 
-For `linux` platforms, `buildContainer` also configures the following namespaces (see {manpage}`unshare(1)`) to isolate the OCI container from the global namespace:
-PID, network, mount, IPC, and UTS.
+::: {.example #ex-ociTools-buildImage}
+# Creating an OCI image.
 
-Note that no user namespace is created, which means that you won't be able to run the container unless you are the `root` user.
+This example uses `ociTools.buildImage` to create a simple container that runs `hello`.
 
-### Inputs {#ssec-pkgs-ociTools-buildContainer-inputs}
+```nix
+{ pkgs }:
+pkgs.ociTools.buildImage {
+  name = "hello";
+  tag = "latest";
+  copyToRoot = [ pkgs.hello ];
+  extraOCIArgs.outputFormat = "tarball";
+}
+```
+:::
 
-`buildContainer` expects an argument with the following attributes:
+## buildLayeredImage {#ssec-pkgs-ociTools-buildLayeredImage}
 
-`args` (List of String)
+This function can be used interchangeably with `dockerTools.buildLayeredImage` to build an OCI image with the underlying layers being individual Nix store paths.
 
-: Specifies a set of arguments to run inside the container.
-  Any packages referenced by `args` will be made available inside the container.
+For the reasons outlined in [](#ssec-pkgs-ociTools-toOCIImage), the store space saving will not be as impactful here as using `dockerTools.buildLayeredImage` directly.
 
-`mounts` (Attribute Set; _optional_)
+Additional, OCI-specific arguments can be passed via `extraOCIArgs`. See [](#ssec-pkgs-ociTools-toOCIImage) for a description of what these arguments can be.
 
-: Would specify additional mounts that the runtime must make available to the container.
+### Examples {#ssec-pkgs-ociTools-buildLayeredImage-examples}
 
-  :::{.warning}
-  As explained in [issue #290879](https://github.com/NixOS/nixpkgs/issues/290879), this attribute is currently ignored.
-  :::
+::: {.example #ex-ociTools-buildLayeredImage}
+# Creating a layered OCI Image.
 
-  :::{.note}
-  `buildContainer` includes a minimal set of necessary filesystems to be mounted into the container, and this set can't be changed with the `mounts` attribute.
-  :::
+This example uses `ociTools.buildImage` to create a simple container that provides multiple tools `{animal}say` tools.
+
+```nix
+{ pkgs }:
+pkgs.ociTools.buildLayeredImage {
+  name = "animal-sayer";
+  tag = "latest";
+  copyToRoot = [
+    pkgs.cowsay
+    pkgs.ponysay
+  ];
+}
+```
+:::
 
-  _Default value:_ `{}`.
+## toOCIImage {#ssec-pkgs-ociTools-toOCIImage}
 
-`readonly` (Boolean; _optional_)
+This function is the base of the other OCI image building functions. It converts a Docker-style tarball into an OCI directory or tarball.
 
-: If `true`, sets the container's root filesystem as read-only.
+Note that due to the nature of `ociTools`, which converts images built with `dockerTools` to OCI images, the image will be kept as:
 
-  _Default value:_ `false`.
+- The individual layer store paths.
+- The resulting Docker-style tarball.
+- The resulting OCI directory or tarball.
 
-`os` **DEPRECATED**
+This makes it less efficient on store space as using `dockerTools` directly.
 
-: Specifies the operating system on which the container filesystem is based on.
-  If specified, its value should follow the [OCI Image Configuration Specification](https://github.com/opencontainers/image-spec/blob/main/config.md#properties).
-  According to the linked specification, all possible values for `$GOOS` in [the Go docs](https://go.dev/doc/install/source#environment) should be valid, but will commonly be one of `darwin` or `linux`.
+### Inputs {#ssec-pkgs-ociTools-toOCIImage-inputs}
 
-  _Default value:_ `"linux"`.
+`toOCIImage` expects an attribute set with the following attributes as its argument:
 
-`arch` **DEPRECATED**
+`docker-tarball` (Path)
 
-: Used to specify the architecture for which the binaries in the container filesystem have been compiled.
-  If specified, its value should follow the [OCI Image Configuration Specification](https://github.com/opencontainers/image-spec/blob/main/config.md#properties).
-  According to the linked specification, all possible values for `$GOARCH` in [the Go docs](https://go.dev/doc/install/source#environment) should be valid, but will commonly be one of `386`, `amd64`, `arm`, or `arm64`.
+: Path of the Docker-style tarball to be converted. In most cases, this will be the
+  output of a `dockerTools.*` builder.
 
-  _Default value:_ `x86_64`.
+`name` (String, _optional_)
 
-### Examples {#ssec-pkgs-ociTools-buildContainer-examples}
+: Name of the resulting output path. If not specified, and if the `docker-tarball` input has a `name`
+  attribute, this will default to the Docker tarballs' name, with the `.tar.gz` suffix exchanged
+  for an `-oci` suffix.
 
-::: {.example #ex-ociTools-buildContainer-bash}
-# Creating an OCI runtime container that runs `bash`
+`outputFormat` (String, _optional_)
 
-This example uses `ociTools.buildContainer` to create a simple container that runs `bash`.
+: Output format of the resulting OCI image. Can either be `directory` (output is an OCI directory) or
+  `tarball` (output is an OCI-style tarball).
 
-```nix
-{
-  ociTools,
-  lib,
-  bash,
-}:
-ociTools.buildContainer {
-  args = [ (lib.getExe bash) ];
-
-  readonly = false;
-}
-```
+### Examples {#ssec-pkgs-ociTools-toOCIImage-examples}
 
-As an example of how to run the container generated by this package, we'll use `runc` to start the container.
-Any other tool that supports OCI containers could be used instead.
+::: {.example #ex-ociTools-toOCIImage}
+# Converting arbitrary Docker tarballs into OCI images.
 
-```shell
-$ nix-build
-(some output removed for clarity)
-/nix/store/7f9hgx0arvhzp2a3qphp28rxbn748l25-join
+This example uses `ociTools.toOCIImage` to convert a Docker-style tarball into an OCI image.
 
-$ cd /nix/store/7f9hgx0arvhzp2a3qphp28rxbn748l25-join
-$ nix-shell -p runc
-[nix-shell:/nix/store/7f9hgx0arvhzp2a3qphp28rxbn748l25-join]$ sudo runc run ocitools-example
-help
-GNU bash, version 5.2.26(1)-release (x86_64-pc-linux-gnu)
-(some output removed for clarity)
+```nix
+{ ociTools, dockerTools }:
+let
+  docker-tarball = pkgs.dockerTools.buildImage {
+    name = "hello";
+    copyToRoot = [ pkgs.hello ];
+  };
+in
+ociTools.toOCIImage {
+  inherit docker-tarball;
+  name = "oci-hello";
+  outputFormat = "tarball";
+}
 ```
 :::
diff --git a/doc/redirects.json b/doc/redirects.json
index f04c43729845..f9f743e81d78 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -104,6 +104,15 @@
   "ex-pkgs-replace-vars-with": [
     "index.html#ex-pkgs-replace-vars-with"
   ],
+  "ex-ociTools-buildImage": [
+    "index.html#ex-ociTools-buildImage"
+  ],
+  "ex-ociTools-buildLayeredImage": [
+    "index.html#ex-ociTools-buildLayeredImage"
+  ],
+  "ex-ociTools-toOCIImage": [
+    "index.html#ex-ociTools-toOCIImage"
+  ],
   "ex-shfmt": [
     "index.html#ex-shfmt"
   ],
@@ -509,6 +518,9 @@
   "sec-debug": [
     "index.html#sec-debug"
   ],
+  "sec-pkgs-ociTools": [
+    "index.html#sec-pkgs-ociTools"
+  ],
   "sec-prefer-remote-fetch": [
     "index.html#sec-prefer-remote-fetch"
   ],
@@ -617,6 +629,27 @@
   "ssec-cosmic-settings-fallback": [
     "index.html#ssec-cosmic-settings-fallback"
   ],
+  "ssec-pkgs-ociTools-buildImage": [
+    "index.html#ssec-pkgs-ociTools-buildImage"
+  ],
+  "ssec-pkgs-ociTools-buildImage-examples": [
+    "index.html#ssec-pkgs-ociTools-buildImage-examples"
+  ],
+  "ssec-pkgs-ociTools-buildLayeredImage": [
+    "index.html#ssec-pkgs-ociTools-buildLayeredImage"
+  ],
+  "ssec-pkgs-ociTools-buildLayeredImage-examples": [
+    "index.html#ssec-pkgs-ociTools-buildLayeredImage-examples"
+  ],
+  "ssec-pkgs-ociTools-toOCIImage": [
+    "index.html#ssec-pkgs-ociTools-toOCIImage"
+  ],
+  "ssec-pkgs-ociTools-toOCIImage-examples": [
+    "index.html#ssec-pkgs-ociTools-toOCIImage-examples"
+  ],
+  "ssec-pkgs-ociTools-toOCIImage-inputs": [
+    "index.html#ssec-pkgs-ociTools-toOCIImage-inputs"
+  ],
   "ssec-stdenv-dependencies": [
     "index.html#ssec-stdenv-dependencies"
   ],
@@ -2313,21 +2346,6 @@
   "ex-dockerTools-streamNixShellImage-addingShellHook": [
     "index.html#ex-dockerTools-streamNixShellImage-addingShellHook"
   ],
-  "sec-pkgs-ociTools": [
-    "index.html#sec-pkgs-ociTools"
-  ],
-  "ssec-pkgs-ociTools-buildContainer": [
-    "index.html#ssec-pkgs-ociTools-buildContainer"
-  ],
-  "ssec-pkgs-ociTools-buildContainer-inputs": [
-    "index.html#ssec-pkgs-ociTools-buildContainer-inputs"
-  ],
-  "ssec-pkgs-ociTools-buildContainer-examples": [
-    "index.html#ssec-pkgs-ociTools-buildContainer-examples"
-  ],
-  "ex-ociTools-buildContainer-bash": [
-    "index.html#ex-ociTools-buildContainer-bash"
-  ],
   "sec-pkgs-portableService": [
     "index.html#sec-pkgs-portableService"
   ],
