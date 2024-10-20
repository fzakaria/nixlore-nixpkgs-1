From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nnn: add gnused dependency
Date: Sun, 20 Oct 2024 12:49:41 +0000
Message-ID: <350019.patch.15e4a3a4b300@nixpkgs.nixlore.dev>
In-Reply-To: <350019@nixpkgs.nixlore.dev>
References: <350019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350019/commits/15e4a3a4b30012ce762563fc0cbd25d5399ab8e7
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some runtime operations depend on `sed`. Requiring `gnused` explicitly
prevents the use of the insufficient builtin `sed` on Darwin.
---
 pkgs/applications/file-managers/nnn/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/file-managers/nnn/default.nix b/pkgs/applications/file-managers/nnn/default.nix
index 6ad01c156338..39f69c62b2b8 100644
--- a/pkgs/applications/file-managers/nnn/default.nix
+++ b/pkgs/applications/file-managers/nnn/default.nix
@@ -10,6 +10,7 @@
 , which
 , musl-fts
 , pcre
+, gnused
   # options
 , conf ? null
 , withIcons ? false
@@ -60,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals withPcre [ "O_PCRE=1" ]
     ++ extraMakeFlags;
 
-  binPath = lib.makeBinPath [ file which ];
+  binPath = lib.makeBinPath [ file which gnused ];
 
   installTargets = [ "install" "install-desktop" ];
 
