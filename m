From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] doas-keepenv: refactor
Date: Tue, 06 May 2025 17:25:40 +0000
Message-ID: <404690.patch.0935d859d1b7@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/0935d859d1b769a4ada8f04c05bc2130ccfacfd1
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doas-keepenv/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index 4828b4b0fedf..aedf79d92acf 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -34,12 +34,11 @@ stdenv.mkDerivation {
     install -m 755 doas-keepenv $out/bin
     install -Dm644 LICENSE $out/share/licenses/doas-keepenv
     install -Dm644 README.md $out/share/doc/doas-keepenv
-    wrapProgram $out/bin/doas-keepenv --prefix PATH : ${
-      lib.makeBinPath [
-        coreutils
+    wrapProgram $out/bin/doas-keepenv --prefix PATH : "${
+      pkgs.lib.makeBinPath [
+        pkgs.coreutils
       ]
-    }
-    # don't add doas to path, 'cause we need the wrapper to funtion
+    }:/run/wrappers/bin/doas"
   '';
 
   meta = {
