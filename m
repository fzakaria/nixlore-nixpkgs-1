From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.*: disable strictDeps
Date: Thu, 25 Jul 2024 05:11:41 +0000
Message-ID: <329822.patch.671a9bda62c7@nixpkgs.nixlore.dev>
In-Reply-To: <329822@nixpkgs.nixlore.dev>
References: <329822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329822/commits/671a9bda62c72bffc097859520690967fd433643
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cmake strictDeps are broken and searches for binaries in both
buildInputs and PATH. strictDeps will eventually be fixed via PR
https://github.com/NixOS/nixpkgs/pull/318226 or a derivative of and when
that happens many of the 400 packages in the kdePackages attribute set
will break due to binaries missing from nativeBuildInputs (but in the
buildInputs)
---
 pkgs/kde/lib/mk-kde-derivation.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 2a983782a417..c93c85a20f51 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -112,7 +112,6 @@ in
 
       # FIXME: figure out what to propagate here
       propagatedBuildInputs = deps ++ extraPropagatedBuildInputs;
-      strictDeps = true;
 
       dontFixCmake = true;
       cmakeFlags = ["-DQT_MAJOR_VERSION=6"] ++ extraCmakeFlags;
