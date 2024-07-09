From: "Bintang Adiputra Pratama" <bintangadiputra@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odin: copy `shared/` directory into ODIN_ROOT
Date: Tue, 09 Jul 2024 15:26:34 +0000
Message-ID: <325877.patch.9ce24ad5fd5b@nixpkgs.nixlore.dev>
In-Reply-To: <325877@nixpkgs.nixlore.dev>
References: <325877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325877/commits/9ce24ad5fd5b6b483cc2910f6f0bed3277635346
X-GitHub-Login: spitulax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 0cf308987bbd..36c82e4f21da 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -58,9 +58,7 @@ stdenv.mkDerivation rec {
     cp odin $out/bin/odin
 
     mkdir -p $out/share
-    cp -r base $out/share/base
-    cp -r core $out/share/core
-    cp -r vendor $out/share/vendor
+    cp -r {base,core,vendor,shared} $out/share
 
     wrapProgram $out/bin/odin \
       --prefix PATH : ${
