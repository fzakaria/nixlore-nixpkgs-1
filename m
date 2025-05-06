From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] Update pkgs/by-name/do/doas-keepenv/package.nix
Date: Tue, 06 May 2025 17:25:41 +0000
Message-ID: <404690.patch.e98ecdccc7e3@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/e98ecdccc7e3a3f2ce8c213f11a65d636091a43a
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross Smyth <18294397+RossSmyth@users.noreply.github.com>
---
 pkgs/by-name/do/doas-keepenv/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index aedf79d92acf..69fb00354a3c 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -32,8 +32,6 @@ stdenv.mkDerivation {
   installPhase = ''
     mkdir -p $out/bin/ $out/share/licenses/doas-keepenv $out/share/doc/doas-keepenv
     install -m 755 doas-keepenv $out/bin
-    install -Dm644 LICENSE $out/share/licenses/doas-keepenv
-    install -Dm644 README.md $out/share/doc/doas-keepenv
     wrapProgram $out/bin/doas-keepenv --prefix PATH : "${
       pkgs.lib.makeBinPath [
         pkgs.coreutils
