From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] singularity-tools: don't preserve store content ownership
Date: Sun, 11 Aug 2024 05:05:05 +0000
Message-ID: <333843.patch.c2eb0aa56e90@nixpkgs.nixlore.dev>
In-Reply-To: <333843@nixpkgs.nixlore.dev>
References: <333843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333843/commits/c2eb0aa56e90cffbdcb82a54f3a9b1419e19c88b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't preserve store content ownership to prepare for unprivileged-build
workflow.
---
 pkgs/build-support/singularity-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
index 66cb4943091a..249c3c8c85f1 100644
--- a/pkgs/build-support/singularity-tools/default.nix
+++ b/pkgs/build-support/singularity-tools/default.nix
@@ -118,7 +118,7 @@ lib.makeExtensible (final: {
             mkdir -p bin ./${builtins.storeDir}
             # Loop over the line-separated paths in $layerClosure
             while IFS= read -r f; do
-              cp -ar "$f" "./$f"
+              cp -r "$f" "./$f"
             done < "$layerClosure"
 
             # TODO(@ShamrockLee):
