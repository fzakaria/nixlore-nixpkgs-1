From: "Julien DIOT" <jd42-git@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] (rPackages.buildRPackage): fix requireX on darwin platforms
Date: Fri, 31 May 2024 08:08:36 +0000
Message-ID: <316086.patch.fe147d5653ed@nixpkgs.nixlore.dev>
In-Reply-To: <316086@nixpkgs.nixlore.dev>
References: <316086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316086/commits/fe147d5653ed57052a12817dd41b1aab697bd0ae
X-GitHub-Login: juliendiot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `requireX` is true, `xvfb-run` is added to the `buildInputs` however
this cannot work on darwin platforms because `xvfb-run` is only for
linux platforms (cf. meta.platforms of xvfb-run).

This fix may not very robust as it is only bypassing `requireX` on darwin
platforms. So the builds of packages that do not actually require X on darwin
could be fixed, but not for those which actually require X.
---
 pkgs/development/r-modules/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index ecbd78c4057d..34c849cf1104 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -4,7 +4,7 @@
 
 stdenv.mkDerivation ({
   buildInputs = buildInputs ++ [R gettext] ++
-                lib.optionals requireX [util-linux xvfb-run] ++
+                lib.optionals (requireX && stdenv.isLinux) [util-linux xvfb-run] ++
                 lib.optionals stdenv.isDarwin [Cocoa Foundation gfortran libiconv];
 
   env.NIX_CFLAGS_COMPILE =
