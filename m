From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] singularity-tools: proper line looping with while-read
Date: Sun, 11 Aug 2024 05:05:04 +0000
Message-ID: <333843.patch.c229d14f505e@nixpkgs.nixlore.dev>
In-Reply-To: <333843@nixpkgs.nixlore.dev>
References: <333843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333843/commits/c229d14f505e64543cd62ba77898016f1059dc1c
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/singularity-tools/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
index 12e35720faf6..66cb4943091a 100644
--- a/pkgs/build-support/singularity-tools/default.nix
+++ b/pkgs/build-support/singularity-tools/default.nix
@@ -116,9 +116,10 @@ lib.makeExtensible (final: {
 
             # Build /bin and copy across closure
             mkdir -p bin ./${builtins.storeDir}
-            for f in $(cat "$layerClosure") ; do
+            # Loop over the line-separated paths in $layerClosure
+            while IFS= read -r f; do
               cp -ar "$f" "./$f"
-            done
+            done < "$layerClosure"
 
             # TODO(@ShamrockLee):
             # Once vmTools.runInLinuxVMm works with `__structuredAttrs = true` (#334705),
