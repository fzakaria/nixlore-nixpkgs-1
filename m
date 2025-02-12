From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] write-good: remove `node_modules/.bin`
Date: Wed, 12 Feb 2025 11:37:35 +0000
Message-ID: <381434.patch.75f37a75239c@nixpkgs.nixlore.dev>
In-Reply-To: <381434@nixpkgs.nixlore.dev>
References: <381434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381434/commits/75f37a75239c8eb11aa3dc5bc7f6920c1e8b6efe
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build by removing broken symlinks.
---
 pkgs/by-name/wr/write-good/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wr/write-good/package.nix b/pkgs/by-name/wr/write-good/package.nix
index 96799b30e910..c682e732de98 100644
--- a/pkgs/by-name/wr/write-good/package.nix
+++ b/pkgs/by-name/wr/write-good/package.nix
@@ -19,6 +19,11 @@ buildNpmPackage rec {
 
   dontNpmBuild = true;
 
+  postInstall = ''
+    # Remove the .bin directory as it contains broken symlinks
+    rm -rf $out/lib/node_modules/write-good/node_modules/.bin
+  '';
+
   meta = {
     description = "Naive linter for English prose";
     homepage = "https://github.com/btford/write-good";
