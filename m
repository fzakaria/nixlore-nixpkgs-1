From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ejabberd: unpin erlang
Date: Sun, 05 Jan 2025 15:07:35 +0000
Message-ID: <371148.patch.3571f03f3185@nixpkgs.nixlore.dev>
In-Reply-To: <371148@nixpkgs.nixlore.dev>
References: <371148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371148/commits/3571f03f3185a3327e6933490aed207e6fc64219
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejabberd/package.nix | 3 +--
 pkgs/top-level/all-packages.nix      | 4 ----
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index 7f0dcb784206..70c366825fa2 100644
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
index e171039a7c21..95e189554919 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18657,10 +18657,6 @@ with pkgs;
     libsoup = libsoup_3;
   };
 
-  ejabberd = callPackage ../by-name/ej/ejabberd/package.nix {
-    erlang = erlang_26;
-  };
-
   wings = callPackage ../by-name/wi/wings/package.nix {
     erlang = erlang_25;
   };
