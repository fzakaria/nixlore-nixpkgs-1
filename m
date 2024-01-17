From: "Tom Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dockerTools: use epoch for layers and mtime
Date: Wed, 17 Jan 2024 02:39:01 +0000
Message-ID: <281443.patch.04d5e5bddcea@nixpkgs.nixlore.dev>
In-Reply-To: <281443@nixpkgs.nixlore.dev>
References: <281443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281443/commits/04d5e5bddcea3de5e442e05856a9d8f383bbd3fc
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The UX improvement of a recent time is primarily for the image itself
and seldom used for layers and individual file.
---
 pkgs/build-support/docker/stream_layered_image.py | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
index d7c63eb43a78..2cc569ada635 100644
--- a/pkgs/build-support/docker/stream_layered_image.py
+++ b/pkgs/build-support/docker/stream_layered_image.py
@@ -324,6 +324,7 @@ def main():
       else datetime.fromisoformat(conf["created"])
     )
     mtime = int(created.timestamp())
+    epoch = int(datetime.fromisoformat("1970-01-01T00:00:01Z").timestamp())
     store_dir = conf["store_dir"]
 
     from_image = load_from_image(conf["from_image"])
@@ -336,7 +337,7 @@ def main():
         for num, store_layer in enumerate(conf["store_layers"], start=start):
             print("Creating layer", num, "from paths:", store_layer,
                   file=sys.stderr)
-            info = add_layer_dir(tar, store_layer, store_dir, mtime=mtime)
+            info = add_layer_dir(tar, store_layer, store_dir, mtime=epoch)
             layers.append(info)
 
         print("Creating layer", len(layers) + 1, "with customisation...",
