From: "ihaveahax" <ian@ianburgwin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hactool: use hostPlatform instead of targetPlatform
Date: Fri, 10 Jan 2025 22:52:41 +0000
Message-ID: <372773.patch.a4ff967c5eac@nixpkgs.nixlore.dev>
In-Reply-To: <372773@nixpkgs.nixlore.dev>
References: <372773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372773/commits/a4ff967c5eac7a981f7cad1709bd691a8e2bbf70
X-GitHub-Login: ihaveamac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/by-name/ha/hactool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hactool/package.nix b/pkgs/by-name/ha/hactool/package.nix
index e38290f51285..8bc55829d8a5 100644
--- a/pkgs/by-name/ha/hactool/package.nix
+++ b/pkgs/by-name/ha/hactool/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   installPhase = ''
-    install -D hactool${stdenv.targetPlatform.extensions.executable} $out/bin/hactool${stdenv.targetPlatform.extensions.executable}
+    install -D hactool${stdenv.hostPlatform.extensions.executable} $out/bin/hactool${stdenv.hostPlatform.extensions.executable}
   '';
 
   meta = with lib; {
