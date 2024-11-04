From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grim: Limit meta.platforms to linux
Date: Mon, 04 Nov 2024 07:43:39 +0000
Message-ID: <353594.patch.4d45876878f2@nixpkgs.nixlore.dev>
In-Reply-To: <353594@nixpkgs.nixlore.dev>
References: <353594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353594/commits/4d45876878f2fa7e25150ff50317c5e2d04dc53c
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.platforms was changed in PR #342840, which causes darwin build failures.

Also update meta.homepage.

ZHF: #352882
---
 pkgs/by-name/gr/grim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grim/package.nix b/pkgs/by-name/gr/grim/package.nix
index 9055acb96dd8..72abbb46c7b0 100644
--- a/pkgs/by-name/gr/grim/package.nix
+++ b/pkgs/by-name/gr/grim/package.nix
@@ -46,11 +46,11 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   meta = {
-    homepage = "https://github.com/emersion/grim";
+    homepage = "https://sr.ht/~emersion/grim";
     description = "Grab images from a Wayland compositor";
     license = lib.licenses.mit;
     mainProgram = "grim";
     maintainers = with lib.maintainers; [ AndersonTorres ];
-    inherit (wayland.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 })
