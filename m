From: "efficacy38" <efficacy38@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] refactor: use bundled winbox icon instead of AUR ver
Date: Sat, 07 Sep 2024 19:03:31 +0000
Message-ID: <340352.patch.f5468f654cb9@nixpkgs.nixlore.dev>
In-Reply-To: <340352@nixpkgs.nixlore.dev>
References: <340352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340352/commits/f5468f654cb9d5116f2e3bea686a3a3607112535
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/winbox/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/winbox/default.nix b/pkgs/tools/admin/winbox/default.nix
index 96e62c9a2dd0..0f5856c1d2cf 100644
--- a/pkgs/tools/admin/winbox/default.nix
+++ b/pkgs/tools/admin/winbox/default.nix
@@ -54,8 +54,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     mkdir -p $out/{bin,share/pixmaps}
 
-    ln -s "${icon}" "$out/share/pixmaps/winbox.png"
-
+    cp -v "assets/img/winbox.png" "$out/share/pixmaps/winbox.png"
     cp -v "WinBox" "$out/bin/"
 
     runHook postInstall
