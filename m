From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] steam-unwrapped: `DESTDIR` -> `PREFIX`, use `placeholder` in `makeFlags`
Date: Tue, 03 Jun 2025 15:36:59 +0000
Message-ID: <413630.patch.6427e30613af@nixpkgs.nixlore.dev>
In-Reply-To: <413630@nixpkgs.nixlore.dev>
References: <413630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413630/commits/6427e30613afe4e487de22e0601bf525fccda3f7
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-unwrapped/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/steam-unwrapped/package.nix b/pkgs/by-name/st/steam-unwrapped/package.nix
index c9c5e0cec510..f3a21165a181 100644
--- a/pkgs/by-name/st/steam-unwrapped/package.nix
+++ b/pkgs/by-name/st/steam-unwrapped/package.nix
@@ -23,8 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   makeFlags = [
-    "DESTDIR=$(out)"
-    "PREFIX="
+    "PREFIX=${placeholder "out"}"
   ];
 
   postInstall = ''
