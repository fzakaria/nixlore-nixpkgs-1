From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lilypond: fix metadata
Date: Tue, 25 Mar 2025 19:22:53 +0000
Message-ID: <393173.patch.9fc299d59513@nixpkgs.nixlore.dev>
In-Reply-To: <393173@nixpkgs.nixlore.dev>
References: <393173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393173/commits/9fc299d5951371146ad8ac0ae21bc755959732c9
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/lilypond/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
index 07a0a42eff1e..c126ad08128f 100644
--- a/pkgs/misc/lilypond/default.nix
+++ b/pkgs/misc/lilypond/default.nix
@@ -124,8 +124,12 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Music typesetting system";
-    homepage = "http://lilypond.org/";
-    license = lib.licenses.gpl3;
+    homepage = "https://lilypond.org/";
+    license = with lib.licenses; [
+      gpl3Plus # most code
+      gpl3Only # ly/articulate.ly
+      ofl # mf/
+    ];
     maintainers = with lib.maintainers; [
       marcweber
       yurrriq
