From: "Josh Heinrichs" <josh.heinrichs@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iterm2: fix passing args on the cli
Date: Tue, 08 Apr 2025 20:45:25 +0000
Message-ID: <397214.patch.1b1672bc9de3@nixpkgs.nixlore.dev>
In-Reply-To: <397214@nixpkgs.nixlore.dev>
References: <397214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397214/commits/1b1672bc9de3f686b7b43a14cbdd5ea0c14d9ed1
X-GitHub-Login: joshheinrichs-shopify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I try to run iterm2 on the cli, I get prompted to approve running
"installerPhase". We appear to be accidentally baking this into the
wrapper script rather than "$@" due to improper escaping.
---
 pkgs/by-name/it/iterm2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/it/iterm2/package.nix b/pkgs/by-name/it/iterm2/package.nix
index 12243e25da32..2fd490ef1896 100644
--- a/pkgs/by-name/it/iterm2/package.nix
+++ b/pkgs/by-name/it/iterm2/package.nix
@@ -34,7 +34,7 @@ stdenvNoCC.mkDerivation rec {
     mkdir -p "$out/bin"
     cat << EOF > "$out/bin/iterm2"
     #!${stdenvNoCC.shell}
-    open -na "$APP_DIR" --args "$@"
+    open -na "$APP_DIR" --args "\$@"
     EOF
     chmod +x "$out/bin/iterm2"
     runHook postInstall
