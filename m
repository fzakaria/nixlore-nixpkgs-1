From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacetimedb: add git to nativeBuildInputs to remove patch
Date: Thu, 15 May 2025 16:53:08 +0000
Message-ID: <407397.patch.b43a300d9fc6@nixpkgs.nixlore.dev>
In-Reply-To: <407397@nixpkgs.nixlore.dev>
References: <407397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407397/commits/b43a300d9fc6df4a54d09d09a7bb5df1436d3012
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spacetimedb/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
index cba31e5699b6..70a0831675ce 100644
--- a/pkgs/by-name/sp/spacetimedb/package.nix
+++ b/pkgs/by-name/sp/spacetimedb/package.nix
@@ -24,13 +24,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     perl
+    git
   ];
 
-  # Replace hardcoded git binary
-  postPatch = ''
-    substituteInPlace crates/cli/build.rs --replace-fail 'Command::new("git")' 'Command::new("${lib.getExe git}")'
-  '';
-
   cargoBuildFlags = [ "-p spacetimedb-standalone -p spacetimedb-cli" ];
 
   checkFlags = [
