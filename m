From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vintagestory: Fix cursor on wayland
Date: Wed, 16 Oct 2024 20:21:15 +0000
Message-ID: <349130.patch.f89556b83e00@nixpkgs.nixlore.dev>
In-Reply-To: <349130@nixpkgs.nixlore.dev>
References: <349130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349130/commits/f89556b83e0090831144233639e7b024942d477a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Capturing and Texture.

Doesn't need to use `LD_PRELOAD`, `LD_LIBRARY_PATH` works.

https://www.github.com/NixOS/nixpkgs/issues/265817#issuecomment-2345008152
(cherry picked from commit 200e2090c294864a878fae51a1811d05d972cfa9)
---
 pkgs/games/vintagestory/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/vintagestory/default.nix b/pkgs/games/vintagestory/default.nix
index 7134139c6250..1135dd758708 100644
--- a/pkgs/games/vintagestory/default.nix
+++ b/pkgs/games/vintagestory/default.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
   ] ++ (with xorg; [
     libX11
     libXi
+    libXcursor
   ]));
 
   desktopItems = makeDesktopItem {
