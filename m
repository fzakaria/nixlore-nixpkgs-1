From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Don't pass nativeBuildInputs from buildNpmPackage to fetchNpmDeps
Date: Wed, 02 Apr 2025 18:39:09 +0000
Message-ID: <395547.patch.1e9054da3bd2@nixpkgs.nixlore.dev>
In-Reply-To: <395547@nixpkgs.nixlore.dev>
References: <395547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395547/commits/1e9054da3bd2de45ebe0372dc9013cdea763726a
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This partially reverts commit fff29a3e5f7991512e790617d1a693df5f3550f6.
---
 pkgs/build-support/node/build-npm-package/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
index 9832e11ed923..747043e3d12a 100644
--- a/pkgs/build-support/node/build-npm-package/default.nix
+++ b/pkgs/build-support/node/build-npm-package/default.nix
@@ -63,7 +63,6 @@ lib.extendMkDerivation {
           patches
           postPatch
           patchFlags
-          nativeBuildInputs
           ;
         name = "${name}-npm-deps";
         hash = npmDepsHash;
