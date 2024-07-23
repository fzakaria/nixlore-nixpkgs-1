From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] darwin.ICU: use llvm-strip compatible flags
Date: Tue, 23 Jul 2024 01:00:42 +0000
Message-ID: <329289.patch.9721bc834a4b@nixpkgs.nixlore.dev>
In-Reply-To: <329289@nixpkgs.nixlore.dev>
References: <329289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329289/commits/9721bc834a4b7ec25ce97c4ee9623049a7767b43
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm-strip does not support `-u`, but `--keep-undefined` is equivalent. It also does not support `-r`, but it behaves that way by default without a flag.
---
 pkgs/os-specific/darwin/apple-source-releases/ICU/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/ICU/default.nix b/pkgs/os-specific/darwin/apple-source-releases/ICU/default.nix
index 7288b44d9ddc..f0376e527a3e 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/ICU/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/ICU/default.nix
@@ -22,7 +22,8 @@ appleDerivation {
       --replace-fail "/usr/bin/" "" \
       --replace-fail "xcrun --sdk macosx --find" "echo -n" \
       --replace-fail "xcrun --sdk macosx.internal --show-sdk-path" "echo -n /dev/null" \
-      --replace-fail "-install_name " "-install_name $out"
+      --replace-fail "-install_name " "-install_name $out" \
+      --replace-fail '-x -u -r -S' '-x --keep-undefined -S'
 
     substituteInPlace icuSources/config/mh-darwin \
       --replace-fail "-install_name " "-install_name $out/"
