From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] stepmania: install desktop entry and icons
Date: Sun, 26 Nov 2023 21:15:31 +0000
Message-ID: <270262.patch.86b4c2178310@nixpkgs.nixlore.dev>
In-Reply-To: <270262@nixpkgs.nixlore.dev>
References: <270262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270262/commits/86b4c2178310d57b411e65ac1cb27e67a95654e9
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/stepmania/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/games/stepmania/default.nix b/pkgs/games/stepmania/default.nix
index 0ee3fdee989b..bfd871a2a1c1 100644
--- a/pkgs/games/stepmania/default.nix
+++ b/pkgs/games/stepmania/default.nix
@@ -66,6 +66,11 @@ stdenv.mkDerivation {
   postInstall = ''
     mkdir -p $out/bin
     ln -s $out/stepmania-5.1/stepmania $out/bin/stepmania
+
+    mkdir -p $out/share/
+    cp -r $src/icons $out/share/
+
+    install -Dm444 $src/stepmania.desktop -t $out/share/applications
   '';
 
   meta = with lib; {
