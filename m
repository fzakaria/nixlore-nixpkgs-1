From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] passh: add hooks to script
Date: Mon, 02 Jun 2025 16:03:47 +0000
Message-ID: <413279.patch.577800ddf86d@nixpkgs.nixlore.dev>
In-Reply-To: <413279@nixpkgs.nixlore.dev>
References: <413279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413279/commits/577800ddf86def28940810038313d0fd15c69a86
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passh/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pa/passh/package.nix b/pkgs/by-name/pa/passh/package.nix
index 97608a37b2b5..1d91a2258d1d 100644
--- a/pkgs/by-name/pa/passh/package.nix
+++ b/pkgs/by-name/pa/passh/package.nix
@@ -16,16 +16,17 @@ stdenv.mkDerivation {
   };
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp passh $out/bin
+    runHook preInstall
+    install -Dm755 passh $out/bin/passh
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/clarkwang/passh";
     description = "Sshpass alternative for non-interactive ssh auth";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.lovesegfault ];
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.lovesegfault ];
     mainProgram = "passh";
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
 }
