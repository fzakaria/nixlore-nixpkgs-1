From: "PedroHLC" <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] elmPackages: sync node version
Date: Thu, 28 Mar 2024 15:21:01 +0000
Message-ID: <299780.patch.a5b7a0ff37bf@nixpkgs.nixlore.dev>
In-Reply-To: <299780@nixpkgs.nixlore.dev>
References: <299780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299780/commits/a5b7a0ff37bfed61f6b015228da6f212c683797c
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/elm/packages/generate-node-packages.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/elm/packages/generate-node-packages.sh b/pkgs/development/compilers/elm/packages/generate-node-packages.sh
index 49e697e43e88..008b64c2f32b 100755
--- a/pkgs/development/compilers/elm/packages/generate-node-packages.sh
+++ b/pkgs/development/compilers/elm/packages/generate-node-packages.sh
@@ -5,6 +5,7 @@ ROOT="$(realpath "$(dirname -- "$(readlink -f -- "${BASH_SOURCE[0]}")")"/../../.
 set -eu -o pipefail
 
 $(nix-build $ROOT -A nodePackages.node2nix --no-out-link)/bin/node2nix \
+    --nodejs-18 \
     -i node-packages.json \
     -o node-packages.nix \
     -c node-composition.nix \
