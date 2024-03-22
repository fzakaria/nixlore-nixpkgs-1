From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] budgie.budgie-desktop-view: disable werror
Date: Fri, 22 Mar 2024 13:44:10 +0000
Message-ID: <298047.patch.be7869747a59@nixpkgs.nixlore.dev>
In-Reply-To: <298047@nixpkgs.nixlore.dev>
References: <298047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298047/commits/be7869747a5943a6019c8b16f0313870b173d84f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only worked because Meson has, until now, disabled warnings for C
code transpiled from Vala.  It will no longer be doing this going
forward.

Link: https://github.com/BuddiesOfBudgie/budgie-desktop-view/issues/28
---
 pkgs/desktops/budgie/budgie-desktop-view/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/budgie/budgie-desktop-view/default.nix b/pkgs/desktops/budgie/budgie-desktop-view/default.nix
index 99d90b8ab888..a1869cfa918c 100644
--- a/pkgs/desktops/budgie/budgie-desktop-view/default.nix
+++ b/pkgs/desktops/budgie/budgie-desktop-view/default.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
   ];
 
+  mesonFlags = [ (lib.mesonBool "werror" false) ];
+
   meta = {
     description = "The official Budgie desktop icons application/implementation";
     homepage = "https://github.com/BuddiesOfBudgie/budgie-desktop-view";
