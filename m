From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] immich: reduce closure size
Date: Wed, 18 Dec 2024 21:44:28 +0000
Message-ID: <366341.patch.d07eb617f678@nixpkgs.nixlore.dev>
In-Reply-To: <366341@nixpkgs.nixlore.dev>
References: <366341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366341/commits/d07eb617f6789131f794d337e7df5d0db130bffe
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular, nodejs-20.18.1-source shouldn't be in the closure.

(cherry picked from commit fbfffc8daee5a1ac332f3ae3a97eba38d455a9ae)
---
 pkgs/by-name/im/immich/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 3d8c2591bc5d..3ab09c8dec0a 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -197,6 +197,10 @@ buildNpmPackage' {
     npm config delete cache
     npm prune --omit=dev
 
+    # remove build artifacts that bloat the closure
+    rm -r node_modules/bcrypt/{build-tmp-napi-v3,node_modules/node-addon-api,src,test}
+    rm -r node_modules/msgpackr-extract/build
+
     mkdir -p $out/build
     mv package.json package-lock.json node_modules dist resources $out/
     ln -s ${web} $out/build/www
