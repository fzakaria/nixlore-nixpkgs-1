From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] w3m: remove dependency on man-db
Date: Mon, 13 Nov 2023 15:47:00 +0000
Message-ID: <267241.patch.77f7ceb734ba@nixpkgs.nixlore.dev>
In-Reply-To: <267241@nixpkgs.nixlore.dev>
References: <267241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267241/commits/77f7ceb734bac101569d74defe7e61b6d0813662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/w3m/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/w3m/default.nix b/pkgs/applications/networking/browsers/w3m/default.nix
index 5d2ea47b34c6..f50ce3b0eb97 100644
--- a/pkgs/applications/networking/browsers/w3m/default.nix
+++ b/pkgs/applications/networking/browsers/w3m/default.nix
@@ -4,7 +4,7 @@
 , graphicsSupport ? !stdenv.isDarwin, imlib2
 , x11Support ? graphicsSupport, libX11
 , mouseSupport ? !stdenv.isDarwin, gpm-ncurses
-, perl, man, pkg-config, buildPackages, w3m
+, pkg-config, buildPackages, w3m
 , testers
 }:
 
@@ -31,10 +31,10 @@ in stdenv.mkDerivation rec {
 
   NIX_LDFLAGS = lib.optionalString stdenv.isSunOS "-lsocket -lnsl";
 
-  # we must set these so that the generated files (e.g. w3mhelp.cgi) contain
-  # the correct paths.
-  PERL = "${perl}/bin/perl";
-  MAN = "${man}/bin/man";
+  # we must set these otherwise the generated files (e.g. w3mhelp.cgi) contains garbage paths
+  # but we rely on any perl/man from PATH to reduce the rebuild count of man-db
+  PERL = "perl";
+  MAN = "man";
 
   makeFlags = [ "AR=${stdenv.cc.bintools.targetPrefix}ar" ];
 
