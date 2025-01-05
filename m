From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] ejabberd: unpin erlang
Date: Sun, 05 Jan 2025 14:48:06 +0000
Message-ID: <371146.patch.93ae24abf758@nixpkgs.nixlore.dev>
In-Reply-To: <371146@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146/commits/93ae24abf7585d55e5365b77a40cc34cead44622
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejabberd/package.nix | 3 +--
 pkgs/top-level/all-packages.nix      | 4 ----
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index 2ca3efb02ebd..1ea6e18fb3b8 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -5,7 +5,6 @@
   libpng,
   libjpeg,
   libwebp,
-  erlang,
   openssl,
   expat,
   libyaml,
@@ -155,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs =
-    [ erlang ]
+    [ beamPackages.erlang ]
     ++ builtins.attrValues beamDeps
     ++ lib.optional withMysql allBeamDeps.p1_mysql
     ++ lib.optional withPgsql allBeamDeps.p1_pgsql
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70ef2c82c1c6..e00b572d113d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18522,10 +18522,6 @@ with pkgs;
     libsoup = libsoup_3;
   };
 
-  ejabberd = callPackage ../by-name/ej/ejabberd/package.nix {
-    erlang = erlang_26;
-  };
-
   wings = callPackage ../by-name/wi/wings/package.nix {
     erlang = erlang_25;
   };
