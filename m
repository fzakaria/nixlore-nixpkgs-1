From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] netlify-cli: Use --replace-fail
Date: Thu, 22 Aug 2024 12:33:47 +0000
Message-ID: <336530.patch.4defdf58a033@nixpkgs.nixlore.dev>
In-Reply-To: <336530@nixpkgs.nixlore.dev>
References: <336530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336530/commits/4defdf58a0335305f549ce9c12b6b5d936ea88e1
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sure it's not effectively dead code.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/web/netlify-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
index a754f3c0ed7c..44571e7827a9 100644
--- a/pkgs/development/web/netlify-cli/default.nix
+++ b/pkgs/development/web/netlify-cli/default.nix
@@ -30,7 +30,7 @@ in buildNpmPackage rec {
   inherit pname version src;
 
   postPatch = ''
-    substituteInPlace package.json --replace 'is-ci ||' 'true ||'
+    substituteInPlace package.json --replace-fail 'is-ci ||' 'true ||'
     rm -rf site
     ln -s ${site} site
   '';
