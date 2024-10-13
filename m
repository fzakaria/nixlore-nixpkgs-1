From: "miyu" <miyu@allthingslinux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] installCheckPhase into /dev/null
Date: Sun, 13 Oct 2024 10:21:23 +0000
Message-ID: <348231.patch.ed977d836b4b@nixpkgs.nixlore.dev>
In-Reply-To: <348231@nixpkgs.nixlore.dev>
References: <348231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348231/commits/ed977d836b4b355fff4a5afe3fb43d1ecb3d19ff
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixedit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/nix/nixedit/default.nix b/pkgs/tools/nix/nixedit/default.nix
index 6b3b36550c68..3012323fbf99 100644
--- a/pkgs/tools/nix/nixedit/default.nix
+++ b/pkgs/tools/nix/nixedit/default.nix
@@ -48,7 +48,7 @@ pkgs.stdenv.mkDerivation {
       exit 1
     fi
 
-    $out/bin/nixedit --help 
+    $out/bin/nixedit --help > /dev/null
   '';
 
   meta = with pkgs.lib; {
