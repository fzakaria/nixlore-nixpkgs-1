From: "Josh Heinrichs" <josh.heinrichs@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postman: fix passing args in darwin app wrapper
Date: Tue, 08 Apr 2025 21:05:33 +0000
Message-ID: <397218.patch.7783213b3f95@nixpkgs.nixlore.dev>
In-Reply-To: <397218@nixpkgs.nixlore.dev>
References: <397218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397218/commits/7783213b3f9557d10381a8cf59860411c8a7e01d
X-GitHub-Login: joshheinrichs-shopify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to incorrect escaping, the wrapper script on Darwin currently bakes
in "installerPhase" rather than "$@". Postman doesn't really seem to do
anything with cli args as far as I can tell, but fixing this aligns it
better with other packages that also provide app wrappers on Darwin.
---
 pkgs/by-name/po/postman/darwin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/postman/darwin.nix b/pkgs/by-name/po/postman/darwin.nix
index e14ad072e574..6eeb1104f6d3 100644
--- a/pkgs/by-name/po/postman/darwin.nix
+++ b/pkgs/by-name/po/postman/darwin.nix
@@ -50,7 +50,7 @@ stdenvNoCC.mkDerivation {
     cp -R . $out/Applications/${appName}
     cat > $out/bin/${pname} << EOF
     #!${stdenvNoCC.shell}
-    open -na $out/Applications/${appName} --args "$@"
+    open -na $out/Applications/${appName} --args "\$@"
     EOF
     chmod +x $out/bin/${pname}
     runHook postInstall
