From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] apple-sdk: fix JSON handling in `lock-sdk-deps.sh`
Date: Fri, 11 Oct 2024 07:32:37 +0000
Message-ID: <347862.patch.29e87ecdd4ee@nixpkgs.nixlore.dev>
In-Reply-To: <347862@nixpkgs.nixlore.dev>
References: <347862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347862/commits/29e87ecdd4eed937f9f922491bac80d17d592c79
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was omitting the SDK version from the structure, probably due
to refactors in response to my own reviews on the SDK rework PR. Oops!
---
 pkgs/by-name/ap/apple-sdk/scripts/lock-sdk-deps.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apple-sdk/scripts/lock-sdk-deps.sh b/pkgs/by-name/ap/apple-sdk/scripts/lock-sdk-deps.sh
index ce2c1f1aeb53..6acff1be02de 100755
--- a/pkgs/by-name/ap/apple-sdk/scripts/lock-sdk-deps.sh
+++ b/pkgs/by-name/ap/apple-sdk/scripts/lock-sdk-deps.sh
@@ -60,7 +60,7 @@ for package in "${packages[@]}"; do
 
     packageHash=$(nix --extra-experimental-features nix-command hash path "$package-$packageTag")
 
-    pkgsjson="{\"$package\": {\"version\": \"$packageVersion\", \"hash\": \"$packageHash\"}}"
+    pkgsjson="{\"$sdkVersion\": {\"$package\": {\"version\": \"$packageVersion\", \"hash\": \"$packageHash\"}}}"
 
     echo "   - Locking $package to version $packageVersion with hash '$packageHash'"
     jq --argjson pkg "$pkgsjson" -S '. * $pkg' "$lockfile" | sponge "$lockfile"
