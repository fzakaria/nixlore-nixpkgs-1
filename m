From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib2geom: Explicitly disable `doCheck` when cross-compiling
Date: Sat, 21 Dec 2024 17:47:41 +0000
Message-ID: <367171.patch.18a46ed9ec43@nixpkgs.nixlore.dev>
In-Reply-To: <367171@nixpkgs.nixlore.dev>
References: <367171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367171/commits/18a46ed9ec43b8ca10c86f43217218fc001d3b3a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid `doCheck = true` since `makeDerivation` will force-disable it when cross-compiling
(d834ba6654fc5fa79c6cc8b0d5cdaa5d8f85fd0e) in a way that is not reflected in `finalAttrs`.
---
 pkgs/by-name/li/lib2geom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lib2geom/package.nix b/pkgs/by-name/li/lib2geom/package.nix
index 25275f714958..58d8863cb30b 100644
--- a/pkgs/by-name/li/lib2geom/package.nix
+++ b/pkgs/by-name/li/lib2geom/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-D2GEOM_BUILD_SHARED=ON"
   ];
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   # TODO: Update cmake hook to make it simpler to selectively disable cmake tests: #113829
   checkPhase =
