From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chickenPackages: fix meta.homepage
Date: Sun, 25 May 2025 18:10:10 +0000
Message-ID: <410880.patch.a59cbef00357@nixpkgs.nixlore.dev>
In-Reply-To: <410880@nixpkgs.nixlore.dev>
References: <410880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410880/commits/a59cbef0035776a3d74f302e0d62f8a68666028e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old endpoint seems unreachable. We are now pointing to the wiki instead.

Closes #407648

(cherry picked from commit 35e5c22876c54a09d1fb1b6e60d8333c4d60fc2a)
---
 pkgs/development/compilers/chicken/5/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chicken/5/default.nix b/pkgs/development/compilers/chicken/5/default.nix
index a3fe5a6da5ac..ec930ef13446 100644
--- a/pkgs/development/compilers/chicken/5/default.nix
+++ b/pkgs/development/compilers/chicken/5/default.nix
@@ -40,7 +40,7 @@ lib.makeScope newScope (self: {
           name = "${pname}-${version}";
           src = self.fetchegg (eggData // { inherit pname; });
           buildInputs = map (x: eggself.${x}) dependencies;
-          meta.homepage = "https://code.call-cc.org/cgi-bin/gitweb.cgi?p=eggs-5-latest.git;a=tree;f=${pname}/${version}";
+          meta.homepage = "https://wiki.call-cc.org/eggref/5/${pname}";
           meta.description = synopsis;
           meta.license =
             (
