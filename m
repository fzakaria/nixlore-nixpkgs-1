From: "Jappie3" <jasper22034@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] dovecot-fts-flatcurve: only build for dovecot 2.3
Date: Sun, 25 May 2025 20:12:37 +0000
Message-ID: <410912.patch.62f476b76156@nixpkgs.nixlore.dev>
In-Reply-To: <410912@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912/commits/62f476b7615641e9bf914b04205653d68f77d42f
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dovecot-fts-flatcurve/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix b/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix
index ab5a20d74ee8..8751a399a894 100644
--- a/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix
+++ b/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
-  dovecot,
+  dovecot_2_3, # this plugin is part of dovecot from 2.4 onwards
   xapian,
 }:
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   ];
 
   configureFlags = [
-    "--with-dovecot=${dovecot}/lib/dovecot"
+    "--with-dovecot=${dovecot_2_3}/lib/dovecot"
     "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
   ];
 
