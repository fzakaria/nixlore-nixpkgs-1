From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sladeUnstable: add fix for crossbuild See commit 2d6382be1e532fb7c46f7c3e1b91034ef9477d63
Date: Wed, 30 Apr 2025 23:39:59 +0000
Message-ID: <403176.patch.e98e87c9bf27@nixpkgs.nixlore.dev>
In-Reply-To: <403176@nixpkgs.nixlore.dev>
References: <403176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403176/commits/e98e87c9bf271a6b26a012db4f53e80f9849e876
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/doom-ports/slade/git.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/doom-ports/slade/git.nix b/pkgs/games/doom-ports/slade/git.nix
index b64811ad5eeb..2cd6de28caba 100644
--- a/pkgs/games/doom-ports/slade/git.nix
+++ b/pkgs/games/doom-ports/slade/git.nix
@@ -54,6 +54,7 @@ stdenv.mkDerivation {
 
   cmakeFlags = [
     "-DwxWidgets_LIBRARIES=${wxGTK}/lib"
+    (lib.cmakeFeature "CL_WX_CONFIG" (lib.getExe' (lib.getDev wxGTK) "wx-config"))
   ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-narrowing";
