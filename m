From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python312Packages.jaxlib: update prefetch.sh
Date: Sun, 08 Dec 2024 09:34:07 +0000
Message-ID: <363130.patch.eb2720ba8068@nixpkgs.nixlore.dev>
In-Reply-To: <363130@nixpkgs.nixlore.dev>
References: <363130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363130/commits/eb2720ba8068c30d48f85c9ca2a0e4baad7bbc18
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jaxlib/prefetch.sh         | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/jaxlib/prefetch.sh b/pkgs/development/python-modules/jaxlib/prefetch.sh
index 46b2573e3c30..22c5253ab0d8 100755
--- a/pkgs/development/python-modules/jaxlib/prefetch.sh
+++ b/pkgs/development/python-modules/jaxlib/prefetch.sh
@@ -2,17 +2,23 @@
 #! nix-shell -i sh -p jq
 
 prefetch () {
-    expr="(import <nixpkgs> { system = \"$2\"; config.cudaSupport = $3; }).python$1.pkgs.jaxlib-bin.src.url"
+    expr="(import <nixpkgs> { system = \"$2\"; config.cudaSupport = true; }).python$1.pkgs.$3.src.url"
     url=$(NIX_PATH=.. nix-instantiate --eval -E "$expr" | jq -r)
     echo "$url"
     sha256=$(nix-prefetch-url "$url")
-    nix hash to-sri --type sha256 "$sha256"
+    nix hash convert --to sri --hash-algo sha256 "$sha256"
     echo
 }
 
-for py in "39" "310" "311" "312"; do
-    prefetch "$py" "x86_64-linux" "false"
-    prefetch "$py" "aarch64-darwin" "false"
-    prefetch "$py" "x86_64-darwin" "false"
-    prefetch "$py" "x86_64-linux" "true"
+for py in "310" "311" "312" "313"; do
+    prefetch "$py" "x86_64-linux" "jaxlib-bin"
+    prefetch "$py" "aarch64-linux" "jaxlib-bin"
+    prefetch "$py" "aarch64-darwin" "jaxlib-bin"
+    prefetch "$py" "x86_64-darwin" "jaxlib-bin"
+    prefetch "$py" "x86_64-linux" "jax-cuda12-plugin"
+    prefetch "$py" "aarch64-linux" "jax-cuda12-plugin"
+done
+
+for arch in "x86_64-linux" "aarch64-linux"; do
+    prefetch "312" "$arch" "jax-cuda12-pjrt"
 done
