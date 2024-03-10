From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] giflib: drop unused 4.1.nix
Date: Sun, 10 Mar 2024 13:30:42 +0000
Message-ID: <294737.patch.ab9370cc21c9@nixpkgs.nixlore.dev>
In-Reply-To: <294737@nixpkgs.nixlore.dev>
References: <294737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294737/commits/ab9370cc21c99f3b7a4dea79e2765b8c92df77a4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fac842bb7abdb0ad0fb215f69a95c32ec9e9eea9)
---
 pkgs/development/libraries/giflib/4.1.nix | 21 ---------------------
 1 file changed, 21 deletions(-)
 delete mode 100644 pkgs/development/libraries/giflib/4.1.nix

diff --git a/pkgs/development/libraries/giflib/4.1.nix b/pkgs/development/libraries/giflib/4.1.nix
deleted file mode 100644
index 8f3ebcf7d3be..000000000000
--- a/pkgs/development/libraries/giflib/4.1.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{lib, stdenv, fetchurl}:
-
-stdenv.mkDerivation rec {
-  pname = "giflib";
-  version = "4.1.6";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/giflib/giflib-${version}.tar.bz2";
-    sha256 = "1v9b7ywz7qg8hli0s9vv1b8q9xxb2xvqq2mg1zpr73xwqpcwxhg1";
-  };
-
-  hardeningDisable = [ "format" ];
-
-  meta = with lib; {
-    description = "A library for reading and writing gif images";
-    branch = "4.1";
-    license = licenses.mit;
-    platforms = platforms.unix;
-  };
-}
-
