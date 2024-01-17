From: "Tom Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dockerTools: document and test stable dates for streamed layers
Date: Wed, 17 Jan 2024 02:39:02 +0000
Message-ID: <281443.patch.cb9fe543b783@nixpkgs.nixlore.dev>
In-Reply-To: <281443@nixpkgs.nixlore.dev>
References: <281443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281443/commits/cb9fe543b78314663638672f2fc1c09a1fd8ac51
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../images/dockertools.section.md             |  2 +-
 .../manual/release-notes/rl-2405.section.md   |  2 ++
 nixos/tests/docker-tools.nix                  | 19 +++++++++++++++++++
 pkgs/build-support/docker/examples.nix        |  7 +++++++
 .../docker/stream_layered_image.py            |  6 ++++--
 5 files changed, 33 insertions(+), 3 deletions(-)

diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index e732e0472926..196a9546a31d 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -373,7 +373,7 @@ See [](#ex-dockerTools-buildLayeredImage-hello) to see how to do that.
 # Building a layered Docker image
 
 The following package builds a layered Docker image that runs the `hello` executable from the `hello` package.
-The Docker image will have name `hello` and tag `latest`.
+The Docker image will have name `hello` and tag `latest`. The created image can have a current timestamp when setting the `created` parameter to "now" - this will only affect the image, not the individual layers.
 
 ```nix
 { dockerTools, hello }:
diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 9e8ef49783ca..51b43aad381e 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -49,6 +49,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - `himalaya` was updated to v1.0.0-beta, which introduces breaking changes. Check out the [release note](https://github.com/soywod/himalaya/releases/tag/v1.0.0-beta) for details.
 
+- `dockerTools.streamLayeredImage` created layers with mtimes using the "now" argument for the `created` parameter. It now uses UNIX time of "1" for the mtime of layers. It will still use "now" for the last customization layer and for setting the creation date of the image itself. This leads to greater re-use of layers between different images.
+
 - The `power.ups` module now generates `upsd.conf`, `upsd.users` and `upsmon.conf` automatically from a set of new configuration options. This breaks compatibility with existing `power.ups` setups where these files were created manually. Back up these files before upgrading NixOS.
 
 - `k9s` was updated to v0.31. There have been various breaking changes in the config file format,
diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
index 90af817e75ed..ab9d0428e33e 100644
--- a/nixos/tests/docker-tools.nix
+++ b/nixos/tests/docker-tools.nix
@@ -214,6 +214,25 @@ in {
             + "| ${pkgs.jq}/bin/jq -r .[].Created"
         )
 
+    with subtest("Ensure Stream Layered Docker layers use a stable date"):
+        docker.succeed(
+            "${examples.unstableDateStreamLayered} | docker load"
+        )
+        assert unix_time_second1 not in docker.succeed(
+            "docker inspect ${examples.unstableDateStreamLayered.imageName}:${examples.unstableDateStreamLayered.imageTag} "
+            + "| ${pkgs.jq}/bin/jq -r .[].Created"
+        )
+        docker.succeed(
+            "${examples.bashNoTagStreamLayered} | docker load"
+        )
+        docker.succeed(
+            "DUPLICATE_LAYERS=$(docker inspect "
+            + "${examples.unstableDateStreamLayered.imageName}:${examples.unstableDateStreamLayered.imageTag} "
+            + "${examples.bashNoTagStreamLayered.imageName}:${examples.bashNoTagStreamLayered.imageTag} "
+            + " | ${pkgs.jq}/bin/jq -r '.[].RootFS.Layers.[]' | sort | uniq -c | grep '2 sha256' | wc -l)"
+            + " && test $DUPLICATE_LAYERS -gt 6"
+        )
+
     with subtest("Ensure Layered Docker images work"):
         docker.succeed(
             "docker load --input='${examples.layered-image}'",
diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index 5784e650dc2e..bf7c9b6fca2c 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -499,6 +499,13 @@ rec {
     contents = pkgs.bashInteractive;
   };
 
+  # streamLayeredImage with unstable date
+  unstableDateStreamLayered = pkgs.dockerTools.streamLayeredImage {
+    name = "bash-no-tag-stream-layered-unstable-date";
+    contents = pkgs.bashInteractive;
+    created = "now";
+  };
+
   # buildLayeredImage with non-root user
   bashLayeredWithUser =
   let
diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
index 2cc569ada635..2c17b1ec086f 100644
--- a/pkgs/build-support/docker/stream_layered_image.py
+++ b/pkgs/build-support/docker/stream_layered_image.py
@@ -324,7 +324,9 @@ def main():
       else datetime.fromisoformat(conf["created"])
     )
     mtime = int(created.timestamp())
-    epoch = int(datetime.fromisoformat("1970-01-01T00:00:01Z").timestamp())
+
+    # int(datetime.fromisoformat("1970-01-01T00:00:01Z").timestamp())
+    epochPlus1 = 1
     store_dir = conf["store_dir"]
 
     from_image = load_from_image(conf["from_image"])
@@ -337,7 +339,7 @@ def main():
         for num, store_layer in enumerate(conf["store_layers"], start=start):
             print("Creating layer", num, "from paths:", store_layer,
                   file=sys.stderr)
-            info = add_layer_dir(tar, store_layer, store_dir, mtime=epoch)
+            info = add_layer_dir(tar, store_layer, store_dir, mtime=epochPlus1)
             layers.append(info)
 
         print("Creating layer", len(layers) + 1, "with customisation...",
