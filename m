From: "Krishnan Shankar" <krishnans2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sauerbraten: fix installPhase symlink source
Date: Wed, 02 Apr 2025 21:41:49 +0000
Message-ID: <395606.patch.ba39714e5de6@nixpkgs.nixlore.dev>
In-Reply-To: <395606@nixpkgs.nixlore.dev>
References: <395606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395606/commits/ba39714e5de6b4d21edebb635527f446514bfbe9
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sauerbraten/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/sauerbraten/package.nix b/pkgs/by-name/sa/sauerbraten/package.nix
index 2951641fbf5f..49925da52112 100644
--- a/pkgs/by-name/sa/sauerbraten/package.nix
+++ b/pkgs/by-name/sa/sauerbraten/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     cp -r "../docs/"* $out/share/doc/sauerbraten/
     cp sauer_client sauer_server $out/share/sauerbraten/
     cp -r ../packages ../data $out/share/sauerbraten/
-    ln -s $out/share/sauerbraten/cube.png $out/share/icon/sauerbraten.png
+    ln -s $out/share/sauerbraten/data/cube.png $out/share/icon/sauerbraten.png
 
     makeWrapper $out/share/sauerbraten/sauer_server $out/bin/sauerbraten_server \
       --chdir "$out/share/sauerbraten"
