From: "Nicolas Goudry" <goudry.nicolas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitkraken: fix update script
Date: Wed, 07 May 2025 09:08:28 +0000
Message-ID: <404878.patch.16dd8b652223@nixpkgs.nixlore.dev>
In-Reply-To: <404878@nixpkgs.nixlore.dev>
References: <404878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404878/commits/16dd8b6522231816bff9c2e776bf19263c83304e
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitkraken/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitkraken/update.sh b/pkgs/by-name/gi/gitkraken/update.sh
index dfc7dd773ac2..b1f7938347e0 100755
--- a/pkgs/by-name/gi/gitkraken/update.sh
+++ b/pkgs/by-name/gi/gitkraken/update.sh
@@ -25,7 +25,7 @@ for arch in "${!tarballs[@]}"; do
   hash=$(nix-hash --sri --type sha256 "$(nix-prefetch-url --print-path --unpack "${tarballs[${arch}]}" | tail -n1)")
   echo >&2 "=== Updating package.nix for ${arch}..."
   # update-source-version expects to be at the root of nixpkgs
-  (cd "${nixpkgs}" && update-source-version gitkraken "${version}" "${hash}" --system="${arch}" --version-key="srcs.${arch}")
+  (cd "${nixpkgs}" && update-source-version gitkraken "${version}" "${hash}" --system="${arch}" --ignore-same-version)
 done
 
 echo >&2 "=== Done!"
