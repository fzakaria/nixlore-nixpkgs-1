From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] postgresql: remove preConfigure CC variable
Date: Thu, 07 Mar 2024 08:30:14 +0000
Message-ID: <293996.patch.6c1e2a44013c@nixpkgs.nixlore.dev>
In-Reply-To: <293996@nixpkgs.nixlore.dev>
References: <293996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293996/commits/6c1e2a44013ca3c1d209914cc186cbe1785a2945
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have been done better by now. There are no references kept
and the build does not fail when removing it.
---
 pkgs/servers/sql/postgresql/generic.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 2608bfb0207e..a69ec29b4226 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -90,9 +90,6 @@ let
 
     env.NIX_CFLAGS_COMPILE = "-I${libxml2.dev}/include/libxml2";
 
-    # Otherwise it retains a reference to compiler and fails; see #44767.  TODO: better.
-    preConfigure = "CC=${stdenv'.cc.targetPrefix}cc";
-
     configureFlags = [
       "--with-openssl"
       "--with-libxml"
