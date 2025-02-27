From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] google-clasp: fix build by removing dangling symlinks
Date: Thu, 27 Feb 2025 13:59:28 +0000
Message-ID: <385556.patch.f100a183b952@nixpkgs.nixlore.dev>
In-Reply-To: <385556@nixpkgs.nixlore.dev>
References: <385556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385556/commits/f100a183b952cac1c9943ad09507fa2a5ef3728d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-clasp/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/go/google-clasp/package.nix b/pkgs/by-name/go/google-clasp/package.nix
index 2fd817bbc1d1..3fd93c28c410 100644
--- a/pkgs/by-name/go/google-clasp/package.nix
+++ b/pkgs/by-name/go/google-clasp/package.nix
@@ -19,6 +19,10 @@ buildNpmPackage rec {
 
   # `npm run build` tries installing clasp globally
   npmBuildScript = [ "compile" ];
+  # Remove dangling symlink of a dependency
+  postInstall = ''
+    rm $out/lib/node_modules/@google/clasp/node_modules/.bin/sshpk-{verify,sign,conv}
+  '';
 
   meta = {
     description = "Develop Apps Script Projects locally";
