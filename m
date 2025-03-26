From: "TessyJames28" <tessyjames28@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kitty: refactor to improve reproducibility
Date: Wed, 26 Mar 2025 13:38:03 +0000
Message-ID: <393392.patch.99f5c0a5853b@nixpkgs.nixlore.dev>
In-Reply-To: <393392@nixpkgs.nixlore.dev>
References: <393392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393392/commits/99f5c0a5853b812bfbb828da177d1cdc0b23af4e
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitty/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index fd8674f00f4c..ccbf89e2ddf9 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -186,8 +186,15 @@ buildPythonApplication rec {
         --disable-link-time-optimization \
         ${commonOptions}
       '';
+      reproducibilityOptions = ''
+        export PYTHONHASHSEED=0
+        export LC_ALL=C.UTF-8
+        export TZ=UTC
+        export SPHINXOPTS="-W -q"
+      '';
     in
     ''
+      ${reproducibilityOptions}
       runHook preBuild
 
       # Add the font by hand because fontconfig does not finds it in darwin
@@ -287,7 +294,7 @@ buildPythonApplication rec {
 
     installShellCompletion --cmd kitty \
       --bash <("$out/bin/kitty" +complete setup bash) \
-      --fish <("$out/bin/kitty" +complete setup fish2) \
+      --fish <("$out/bin/kitty" +complete setup fish2 | LC_ALL=C sort) \
       --zsh  <("$out/bin/kitty" +complete setup zsh)
 
     terminfo_src=${
